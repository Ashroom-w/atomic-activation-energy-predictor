import sys
from pymatgen.core import Structure
from pymatgen.io.cif import CifWriter

def generate_supercell(input_cif_path, output_cif_path, supercell_size=(1, 1, 1)):
    structure = Structure.from_file(input_cif_path)
    supercell_structure = structure * supercell_size
    cif_writer = CifWriter(supercell_structure)
    cif_writer.write_file(output_cif_path)

if __name__ == "__main__":
    input_cif_path = sys.argv[1]
    output_cif_path = sys.argv[2]
    supercell_size = (1, 1, 1)
    generate_supercell(input_cif_path, output_cif_path, supercell_size)
