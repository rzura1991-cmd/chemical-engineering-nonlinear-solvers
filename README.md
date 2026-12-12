Undergraduate Chemical Engineering Project: Nonlinear Solvers & Thermodynamic Models

A collection of Python scripts, numerical root-finding algorithms, and Jupyter Notebooks developed for solving nonlinear equations in chemical engineering—covering real gas compressibility, enthalpy/entropy departures, and multicomponent vapor-liquid equilibrium (VLE).

Project Overview

This repository organizes the computational routines developed for my undergraduate graduation project in Chemical Engineering. Rather than relying on black-box solver libraries, the root-finding algorithms and thermodynamic property models are implemented directly using numpy.

Key Modules & Capabilities

• Numerical Methods (Python/Metodos_numericos/):
	• Root-Finding Algorithms: Custom implementations of Newton-Raphson (rootNewton_cubic2.py), Secant (rootSecantePlus2Ap2.py), Regula Falsi (rootRegulaFA2p2.py, rootRegulaFA2p3.py), and bracketing methods (rootBracket_3p3.py).
	• Numerical Integration: Romberg integration (RomberT.py) for thermodynamic property calculations.
• Thermodynamics & Phase Equilibrium (Python/opuIII/):
	• Bubble & Dew Point Solvers: Algorithms for calculating bubble pressure (BurbP.py), bubble temperature (BurbT.py), dew pressure (RoP.py), and dew temperature (RoT.py) for multicomponent mixtures.
	• Flash Distillation: Isothermal flash vaporization routines (Vaporz_ins.py, Vaporz_ins2.py).
	• Activity Coefficient & Fugacity Models: Implementations of NRTL (NRTLcomp.py), UNIFAC (UNIFAC2.py, UNIFAC3.py, UNIFAC4.py), Wilson (Wcomp.py), mixture fugacity coefficients (phiCM.py), and vapor pressure equations (fpres_vap.py).
	• Real Gases & Departure Functions: Compressibility factor calculations (fv2.py) and enthalpy/entropy departure functions (CalcDH_DS.py, Hr_Sr_calc.py).
• Interactive Notebooks (Python/Cuadernos_Jupyter/):
	• Step-by-step worked examples demonstrating compressibility factor calculations, multicomponent bubble point estimation, and flash distillation.
• Validation & Test Suites (Pruebas/):
	• Test scripts verifying solver convergence and thermodynamic outputs across different operating conditions.

Repository Structure

Show Code
Download diagram SVG

Getting Started


Prerequisites

• Python 3.10 or higher
• Conda (Miniconda or Anaconda) or standard Python venv

Installation

1. Clone the repository:bash
git clone https://github.com/<your-username>/<your-repo-name>.git
cd <your-repo-name>
Use code with caution.
2. Create and activate a dedicated Conda environment:bash
conda create -n cheme-project python=3.12 -y
conda activate cheme-project
Use code with caution.
3. Install the required packages:bash
pip install -r requirements.txt
Use code with caution.

Usage


Running Jupyter Notebooks

Launch Jupyter from the root directory of the repository:
bash
jupyter notebook
Use code with caution.
Navigate to Python/Cuadernos_Jupyter/ and open any .ipynb file.

Importing Custom Modules

Because the source modules are organized across topic subfolders under Python/, import setup_paths at the top of any script or notebook run from outside a module's immediate directory:
python
import setup_paths
from BurbT import yBurbt
from RoT import xRot
from Vaporz_ins import vi
Use code with caution.

Academic Context

• Field: Chemical Engineering — Thermodynamics & Separation Processes (Unit Operations)
• Note on Figures: Summary plots included in the original thesis manuscript were generated separately using matplotlib from the numerical outputs produced by these routines.