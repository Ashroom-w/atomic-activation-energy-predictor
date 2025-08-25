import sys
import os
import numpy as np
from pymatgen.core import Lattice

# 模糊匹配最近半径（欧几里得距离）
def find_nearest_radius(coord, radius_dict, tol=1e-3):
    for k, r in radius_dict.items():
        if np.linalg.norm(np.array(coord) - np.array(k)) < tol:
            return r
    return 1.0  # 默认半径

def parse_vesta_and_net_to_cif(vesta_filename, cif_filename):
    net_filename = vesta_filename.replace(".vesta", ".net")
    spt_filename = cif_filename.replace(".cif", "_spacefill.spt")

    # Step 1: 读取 net 文件中的坐标与半径
    radius_by_coord = {}

    if os.path.exists(net_filename):
        with open(net_filename, "r", encoding="utf-8") as f:
            lines = f.readlines()

        in_table = False
        in_conn = False
        for line in lines:
            line = line.strip()
            if not line:
                continue
            if line.startswith("Interstitial table"):
                in_table = True
                in_conn = False
                continue
            elif line.startswith("Connection table"):
                in_table = False
                in_conn = True
                continue

            if in_table:
                parts = line.split()
                if len(parts) >= 6:
                    try:
                        x, y, z = map(float, parts[2:5])
                        radius = float(parts[5])
                        radius_by_coord[(round(x, 6), round(y, 6), round(z, 6))] = radius
                    except ValueError:
                        continue

            elif in_conn:
                parts = line.split()
                if len(parts) >= 9:  # ensure we have enough columns
                    try:
                        x, y, z = map(float, parts[5:8])       # 第 6~8 列是坐标
                        radius = float(parts[8])              # 第 9 列是半径
                        radius_by_coord[(round(x, 6), round(y, 6), round(z, 6))] = radius
                    except ValueError:
                        continue

    # Step 2: 解析 .vesta 文件并构造原子信息（排除靠近 a 轴的）
    with open(vesta_filename, "r", encoding="utf-8") as f:
        lines = f.readlines()

    cell_params = None
    atoms, atom_coords, atom_names, atom_radii = [], [], [], []
    atom_index = 0
    atomno = 1  # 用于 .spt 的原子编号（从 1 开始）

    for i, line in enumerate(lines):
        if line.strip().upper().startswith("CELLP"):
            parts = line.strip().split()
            if len(parts) >= 7:
                cell_params = list(map(float, parts[1:7]))
            else:
                j = i + 1
                cell_params = []
                while j < len(lines) and len(cell_params) < 6:
                    cell_params += list(map(float, lines[j].strip().split()))
                    j += 1

        elif line.strip().upper().startswith("STRUC"):
            j = i + 1
            while j < len(lines) and lines[j].strip():
                parts = lines[j].strip().split()
                if len(parts) >= 7:
                    symbol = parts[1]
                    x, y, z = map(float, parts[4:7])
                    if not (0 <= x <= 1 and 0 <= y <= 1 and 0 <= z <= 1):
                        j += 1
                        continue
                    # 过滤掉“y 和 z 接近 0”的原子
                    if abs(y) < 0.03 and abs(z) < 0.03:
                        j += 1
                        continue
                    atoms.append(symbol)
                    atom_coords.append([x, y, z])
                    atom_names.append(f"{symbol}{atom_index}")
                    radius = find_nearest_radius((x, y, z), radius_by_coord)
                    atom_radii.append(radius)
                    atom_index += 1
                j += 1

    if not cell_params or not atoms:
        raise ValueError("VESTA 文件中缺少结构或晶格信息")

    lattice = Lattice.from_parameters(*cell_params)

    # Step 3: 写 CIF 文件
    with open(cif_filename, "w", encoding="utf-8") as f:
        f.write("# generated from VESTA + NET\n")
        f.write("data_generated\n")
        f.write("_symmetry_space_group_name_H-M   'P 1'\n")
        f.write(f"_cell_length_a   {lattice.a:.6f}\n")
        f.write(f"_cell_length_b   {lattice.b:.6f}\n")
        f.write(f"_cell_length_c   {lattice.c:.6f}\n")
        f.write(f"_cell_angle_alpha   {lattice.alpha:.6f}\n")
        f.write(f"_cell_angle_beta   {lattice.beta:.6f}\n")
        f.write(f"_cell_angle_gamma   {lattice.gamma:.6f}\n")
        f.write("_symmetry_Int_Tables_number   1\n")
        f.write("_chemical_formula_sum   'Interstitial'\n")
        f.write("_cell_formula_units_Z   1\n")
        f.write("loop_\n")
        f.write("_symmetry_equiv_pos_site_id\n")
        f.write("_symmetry_equiv_pos_as_xyz\n")
        f.write(" 1 'x, y, z'\n\n")

        f.write("loop_\n")
        f.write("_atom_site_type_symbol\n")
        f.write("_atom_site_label\n")
        f.write("_atom_site_symmetry_multiplicity\n")
        f.write("_atom_site_fract_x\n")
        f.write("_atom_site_fract_y\n")
        f.write("_atom_site_fract_z\n")
        f.write("_atom_site_occupancy\n")
        f.write("_atom_site_u_iso_or_equiv\n")

        for i, (symbol, coord, radius) in enumerate(zip(atoms, atom_coords, atom_radii)):
            x, y, z = coord
            label = atom_names[i]
            f.write(f"{symbol} {label} 1 {x:.6f} {y:.6f} {z:.6f} 1.00 {radius:.4f}\n")

    # Step 4: 写 Jmol spacefill 脚本
    with open(spt_filename, "w", encoding="utf-8") as spt:
        for i, (element, r) in enumerate(zip(atoms, atom_radii)):
            if element in {"He", "Ne"}:
                spt.write(f"select (atomno={i + 1} and element={element}); spacefill {int(r * 120)};\n")

    print(f"转换完成: {cif_filename}")
    print(f"Jmol spacefill 脚本: {spt_filename}")

if __name__ == "__main__":
    vesta_path = sys.argv[1]
    cif_path = vesta_path.replace(".vesta", "_converted.cif")
    parse_vesta_and_net_to_cif(vesta_path, cif_path)
