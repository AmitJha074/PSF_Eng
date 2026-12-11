# PSF_Eng
%Author - Amit Kumar Jha.
This repository contains Matlab files for single pupil plane phase mask optimization for Gaussian and Sinc ASF
This repository contains the following files as of now - last updated ( Dec 11,2026)
1. Annealing.m
2. CRB.m
3. FisherPSF.m
4. rfilexp.m
5. PSF.m

Edit the PSF.m file for the type of PSF you want to select ( Gaussian or Sinc ASF)
Edit rfilexp.m for the number of bins you want to add for your single pupil plane phase mask ( the example is for 2 bins only)
FisherPSF.m calculates the Fisher Information at a given parameter value
CRB.m is Cramer Rao Bound ( just inverse of Fisher information value). 
One has to run Annealing.m to see the optimization results which is saved in the variable x. It also has variables lb and ub which corresponds to lower and upper bound value of the phase mask (o,pi).

% Example  - when you run the code for Gaussian ASF, x comes out to be [0,pi] and [0,0] for Sinc ASF respectively. 
# End

