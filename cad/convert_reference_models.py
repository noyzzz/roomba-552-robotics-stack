import os
import sys

import FreeCAD
import Import
import Mesh


def convert(source, destination):
    doc = Import.open(source)
    solids = [obj for obj in doc.Objects if hasattr(obj, "Shape") and not obj.Shape.isNull()]
    if not solids:
        raise RuntimeError(f"No solid geometry found in {source}")
    Mesh.export(solids, destination)
    print(f"Converted {source} -> {destination}")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("usage: convert_reference_models.py INPUT OUTPUT")
    source = os.path.abspath(sys.argv[1])
    destination = os.path.abspath(sys.argv[2])
    os.makedirs(os.path.dirname(destination), exist_ok=True)
    convert(source, destination)
