
#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")"

echo "========================================"
echo " Python Dashboard Environment Setup"
echo "========================================"

# 1. Verify Python version
echo "Checking Python version..."
python3 --version

python3 -c 'import sys; assert sys.version_info[:2] == (3, 12), "Python 3.12 is required"'

# 2. Create virtual environment
echo "Creating virtual environment..."

if [ ! -d ".venv" ]; then
    python3 -m venv .venv
fi

# 3. Activate virtual environment
source .venv/bin/activate

# 4. Upgrade package installer
echo "Upgrading pip..."
python -m pip install --upgrade pip

# 5. Install required libraries
echo "Installing required libraries..."
python -m pip install -r requirements.txt

# 6. Configure Jupyter kernel
echo "Configuring Jupyter kernel..."

python -m ipykernel install --user \
    --name dashboard-env \
    --display-name "Python (Dashboard Environment)"

# 7. Verify installed dependencies
echo "Verifying installed dependencies..."
python -m pip check

python -c "import pandas, numpy, plotly, streamlit, openpyxl, matplotlib, seaborn, ipykernel; print('All required libraries imported successfully.')"

# 8. Setup completed
echo "========================================"
echo " Environment setup completed!"
echo " Python, libraries and Jupyter are ready."
echo " Happy Learning!"
echo "========================================"
