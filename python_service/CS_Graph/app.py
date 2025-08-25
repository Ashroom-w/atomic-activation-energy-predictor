from flask import Flask, request, jsonify
import os
from cs_convert_to_graph import get_cs_graph, atoms_edges_init
from cal_geo_info import cal_geometric_info

app = Flask(__name__)

@app.route('/health', methods=['GET'])
def health_check():
    return jsonify({"status": "running"}), 200

# 定义 Flask 路由，接收 POST 请求
@app.route('/crystal_structure', methods=['POST'])
def convert():
    try:
        # 获取 JSON 请求数据
        data = request.json
        cif_path = data.get("cif_path")  # CIF 文件路径
        save_directory = data.get("save_directory")  # 用户专属保存目录
        radius = data.get("radius")  # 截断距离
        max_num_nbr = data.get("max_num_nbr")  # 最大邻居数
        includeGeometricInfo = data.get("includeGeometricInfo") #是否添加几何信息
        geoDimension = data.get("geoDimension")  #几何信息维度

        # 检查输入
        if not cif_path or not os.path.exists(cif_path):
            return jsonify({"error": "CIF 文件路径不存在！"}), 400
        if not save_directory:
            return jsonify({"error": "保存目录未指定！"}), 400
        if radius is None or not isinstance(radius, (int, float)):
            return jsonify({"error": "截断距离（radius）无效！"}), 400
        if max_num_nbr is None or not isinstance(max_num_nbr, int):
            return jsonify({"error": "最大邻居数（max_num_nbr）无效！"}), 400

        # 确保保存目录存在
        os.makedirs(save_directory, exist_ok=True)

        # 获取文件名和目录
        file_name = os.path.basename(cif_path)
        cif_dir = os.path.dirname(cif_path)

        # 初始化转换器
        ari, gdf = atoms_edges_init()

        # 调用转换函数
        result = get_cs_graph(cif_dir, file_name, save_directory, max_num_nbr, radius, ari, gdf)

        # 如果勾选了“添加几何信息”，则额外执行几何计算
        if includeGeometricInfo:
            if geoDimension is None or not isinstance(geoDimension, int):
                return jsonify({"error": "几何信息维度（geoDimension）无效！"}), 400

            cal_geometric_info(cif_dir, file_name, save_directory, radius, max_num_nbr, geoDimension)

            file_base = os.path.splitext(file_name)[0]
            result.update({
                "angles_file": os.path.join(save_directory, f"{file_base}_angles.txt"),
                "distances_file": os.path.join(save_directory, f"{file_base}_distances.txt"),
                "positions_file": os.path.join(save_directory, f"{file_base}_positions.txt")
            })

        # 返回生成的文件路径
        return jsonify({
            "message": "转换成功",
            "result": result
        }), 200
    except Exception as e:
        print(f"处理文件时出错: {str(e)}")
        return jsonify({"error": str(e)}), 500


if __name__ == '__main__':
    # 启动 Flask 服务，监听 5000 端口
    app.run(host='0.0.0.0', port=5000)
