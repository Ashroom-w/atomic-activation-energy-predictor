from flask import Flask, request, jsonify
import os
import traceback
from main import cal_interstitial_networks  # 导入核心功能模块

app = Flask(__name__)

@app.route('/health', methods=['GET'])
def health_check():
    return jsonify({"status": "running"}), 200

@app.route('/interstice-network', methods=['POST'])
def interstice_network():
    try:
        # 获取请求数据
        data = request.json

        # 打印收到的请求内容
        print("Received request from backend:", data)

        filename = data.get('cif_path')  # 输入 CIF 文件路径
        save_directory = data.get('save_directory')  # 结果保存路径
        migrant = data.get('migrant_ion')  # 获取迁移离子

        # 检查输入参数
        if not filename or not save_directory:
            return jsonify({
                "status": "error",
                "message": "Missing required parameters: 'cif_path' or 'save_directory'"
            }), 400

        if not os.path.exists(filename):
            return jsonify({
                "status": "error",
                "message": f"CIF file does not exist: {filename}"
            }), 400

        # 调用核心功能，生成结果文件
        in_x, in_edge_attr, in_edge_index = cal_interstitial_networks(
            filename=filename,
            migrant=migrant,
            save_directory=save_directory,
            ntol=0.02,
            rad_flag=True,
            lower=0.4,
            upper=10.0,
            rad_dict=None
        )

        # 返回结果
        return jsonify({
            "status": "success",
            "message": "Interstitial network analysis completed successfully",
            "results": {
                "feature_matrix_shape": list(in_x.shape),
                "edge_attributes_length": len(in_edge_attr),
                "edge_index_length": len(in_edge_index)
            },
            "save_directory": save_directory
        })

    except Exception as e:
        # 捕获异常并返回错误信息
        traceback.print_exc()
        return jsonify({
            "status": "error",
            "message": f"An error occurred: {str(e)}"
        }), 500


if __name__ == '__main__':
    # 启动 Flask 服务
    app.run(host="0.0.0.0", port=5001)
