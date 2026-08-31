# cleanup-report.py - Audit a folder of DWGs and print a health report
# Usage: python cleanup-report.py ./drawings
import os, sys

try:
    import ezdxf
except ImportError:
    print("Please install ezdxf: pip install ezdxf")
    sys.exit(1)

def audit(path):
    doc = ezdxf.readfile(path)
    msp = doc.modelspace()
    total = len(list(msp))
    layers = len(doc.layers)
    unused = [l.dxf.name for l in doc.layers if not any(
        e.dxf.layer == l.dxf.name for e in msp)]
    return total, layers, unused

def main():
    folder = sys.argv[1] if len(sys.argv) > 1 else "."
    for name in sorted(os.listdir(folder)):
        if name.lower().endswith(".dwg"):
            try:
                total, layers, unused = audit(os.path.join(folder, name))
                print("%s: entities=%d layers=%d unused=%d" %
                      (name, total, layers, len(unused)))
            except Exception as exc:
                print("%s: ERROR %s" % (name, exc))

if __name__ == "__main__":
    main()
