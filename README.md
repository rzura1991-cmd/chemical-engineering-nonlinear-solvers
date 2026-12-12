# Project Setup & Git Upload Guide

This guide documents how to set up the local environment, run Scilab inside Jupyter Notebook/JupyterLab, and upload changes to GitHub for this repository (`F:\version25`).

---

## 1. Local Environment Setup (Windows PowerShell)

1. Open PowerShell in the project directory:
   ```powershell
   cd F:\version25
   ```
2. Activate the Python virtual environment:
   ```powershell
   .\.venv\Scripts\Activate.ps1
   ```
   *(Your prompt should now begin with `(.venv)`.)*

---

## 2. Using Scilab with Jupyter Notebook / JupyterLab

### Install Jupyter and the Scilab Kernel
With `(.venv)` active, install the required packages and register the Scilab kernel:
```powershell
pip install ipython==8 jupyterlab scilab_kernel
python -m scilab_kernel install --user
```

### Verify the Scilab Connection
Run the diagnostic check to verify that Jupyter detects your Scilab installation:
```powershell
python -m scilab_kernel.check
```
- If Scilab is not detected automatically, set the `SCILAB_EXECUTABLE` environment variable to your `WScilex-cli.exe` path (adjust the version folder to match your installation):
  ```powershell
  $env:SCILAB_EXECUTABLE="C:\Program Files\scilab-2025.0.0\bin\WScilex-cli.exe"
  ```

### Launch Jupyter and Run Scilab Code
1. Start JupyterLab or classic Jupyter Notebook:
   ```powershell
   jupyter lab
   ```
   *(Or run `jupyter notebook` for the classic interface.)*
2. Click the **Scilab** icon under **Notebook** (or select **New -> Scilab**).
3. Test the kernel in a cell (`Shift + Enter` to execute):
   ```scilab
   t = linspace(0, 2*%pi, 100);
   plot(t, sin(t));
   ```
4. To execute existing project scripts from your `Scilab/` directory inside a cell:
   ```scilab
   exec("Scilab/your_script.sce", -1);
   ```

---

## 3. Uploading Changes to GitHub

### One-Time Git Configuration (If Needed)
Ensure your Git author name and email are configured properly:
```powershell
git config --global --replace-all user.name "Raul Zura"
git config --global user.email "367137504+rzura1991-cmd@users.noreply.github.com"
```

### Initial Repository Upload Workflow
1. Initialize Git and stage your project files (excluding `.venv` via `.gitignore`):
   ```powershell
   git init
   git add .gitignore pyproject.toml requirements.txt setup_paths.py Scilab/ Python/ Pruebas/
   ```
2. Verify staged files before committing:
   ```powershell
   git status
   ```
3. Commit your changes and push to the `main` branch:
   ```powershell
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<your-repo-name>.git
   git push -u origin main
   ```

### Routine Updates (Adding or Editing Files)
Whenever you create or modify files (such as updating `README.md` or adding new scripts), run:
```powershell
git status
git add .
git commit -m "Describe your changes"
git push
```
