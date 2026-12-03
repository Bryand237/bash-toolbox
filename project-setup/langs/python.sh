#!/bin/bash

create_project() {
    local dir="$1"
    local name="$2"
    local package_name="${name//[-]/_}"

    mkdir -p "$dir/src/$package_name" "$dir/tests"

    cat > "$dir/src/$package_name/__init__.py" << 'EOF'
EOF

    cat > "$dir/src/$package_name/main.py" << EOF
def main():
    print("Hello, $name!")

if __name__ == "__main__":
    main()
EOF

    cat > "$dir/tests/test_main.py" << EOF
from $package_name.main import main

def test_main(capsys):
    main()
    captured = capsys.readouterr()
    assert "Hello, $name!" in captured.out
EOF

    cat > "$dir/requirements.txt" << 'EOF'
pytest
EOF

    cat > "$dir/.gitignore" << 'EOF'
__pycache__/
*.pyc
.venv/
EOF
}