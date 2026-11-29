# Computations in Iwasawa Theory 

This respository contains SageMath code to compute $p$-adic $L$-functions, Iwasawa power series and $\lambda$-invariants of Dirichlet characters $\chi$. The code is based on several papers.

[On Iwasawa lambda-invariants for abelian number fields and random matrix heuristics](https://arxiv.org/abs/2207.06287) is a paper (2023) by Daniel Delbourgo and Heiko Knospe, published in [Math. Comp. 92 (2023), 1817-1836](https://doi.org/10.1090/mcom/3823). 

[Special values of p-adic L-functions and Iwasawa λ-invariants of Dirichlet characters](https://rdcu.be/fvsB7) is a paper by Heiko Knospe, published in [Research in Number Theory 12, 76 (2026)](https://link.springer.com/article/10.1007/s40993-026-00762-x).   

The repository [iwasawa-power-series](https://github.com/knospe/iwasawa-power-series) contains the computational code, algorithms, and numerical verification data accompanying the preprint **Refined random matrix conjectures for zeros of $p$-adic $L$-functions** by Heiko Knospe, Jiahe Shen, and Roger Van Peski available at [https://arxiv.org/abs/2611.17706](https://arxiv.org/abs/2611.17706).   

The SageMath code used for the computations and to generate the data of the preprint **Ideal Lattices, Ideal Class Groups and 
Parameter Security for Ring-LWE** is [is available here](class_numbers_cyclotomic_fields.ipynb). The relative class numbers of cyclotomic fields can be computed with [this SageMath script](minus_class_numbers.sage).


## SageMath Code 
[Computation of the values of p-adic L-functions for Dirichlet characters](padic_lfunction_dirichlet.ipynb)   
[Computation of the Iwasawa power series for Dirichlet characters using series expansions](power_series_dirichlet.ipynb)  
[The Iwasawa power series for Dirichlet characters via interpolation of Bernoulli numbers](power_series_interpolation.ipynb)   
[The 𝜆-invariant of the Iwasawa power series for Dirichlet characters via interpolation of Bernoulli numbers](power_series_lambda.ipynb)     
[Proportion of irregular primes for Dirichlet characters of fixed order](irregular.ipynb)   
[Computation of 𝜆-invariants using special values of p-adic L-functions (sections 3 and 4 of the paper "Special values of p-adic L-functions and Iwasawa λ-invariants", rank 1 and rank 0 case)](lambda_special_values.ipynb)  
[Efficient computation of the Iwasawa 𝜆-invariant for arbitary Dirichlet characters (section 5 of the "Special values" paper)](lambda_computation.ipynb)    
[An alternative computation of the Iwasawa 𝜆-invariant using the value at s=1 (section 5 of the "Special values" paper)](lambda_computation_s=1.ipynb)    
[Computations of class numbers of cyclotomic fields (Worksheet for the "Ideal lattices" paper)](class_numbers_cyclotomic_fields.ipynb)   
[Efficient computation of relative class numbers (SageMath script for the "Ideal lattices" paper)](minus_class_numbers.sage)

## Data
Tables of $\lambda$-invariants for small $\chi$ and $p$ are provided in an [Appendix](https://github.com/knospe/iwasawa/blob/main/Lambda_Invariants_Abelian_Number_Fields_appendix.pdf) to our paper on Iwasawa $\lambda$-invariants for abelian number fields. A text version of the data is available here:    
[Table for p=3](https://github.com/knospe/iwasawa/blob/main/lambda3-1000.txt)   
[Table for p=5](https://github.com/knospe/iwasawa/blob/main/lambda5-1000.txt)   
[Table for p=7](https://github.com/knospe/iwasawa/blob/main/lambda7-1000.txt)   
Note that $\lambda_p(\chi)=0$ if a character is not listed (resp. $\lambda_p(\chi)=1$ in the trivial zero (rank one) case). The precise conditions are explained in the [Appendix](https://github.com/knospe/iwasawa/blob/main/Lambda_Invariants_Abelian_Number_Fields_appendix.pdf).
The code for the computations of these tables can be found [here](https://github.com/knospe/iwasawa/blob/main/power_series_lambda.ipynb).

[Numerical data for the paper "Special values of p-adic L-functions and Iwasawa λ-invariants of Dirichlet characters".](data-lambda-invariants.md)

## References
Daniel Delbourgo, A Dirichlet series expansion for the $p$-adic zeta-function, Journal of the Australian Math. Society 81 (2006), 215-224.

Daniel Delbourgo, The convergence of Euler products over $p$-adic number fields, Proceedings of the Edinburgh Math. Society 52 (2009), 583-606.

Daniel Delbourgo and Qin Chao, On $\lambda$-invariants attached to cyclic cubic number fields, LMS Journal of Comput. Math. 18 (2015), 684-698.

Daniel Delbourgo and Heiko Knospe, On Iwasawa $\lambda$-invariants for abelian number fields and random matrix heuristics. Math. Comp. 92 (2023), 1817-1836.

Heiko Knospe and Lawrence Washington, Dirichlet series expansions of $p$-adic $L$-functions, Abhandlungen aus dem Mathematischen Seminar der Universität Hamburg 91 (2021), 325-334. Open access at https://link.springer.com/article/10.1007/s12188-021-00244-0.

Heiko Knospe, Special values of $p$-adic L-functions and Iwasawa $\lambda$-invariants of Dirichlet characters, [Res. number theory 12, 76 (2026)](https://link.springer.com/article/10.1007/s40993-026-00762-x) (open access).

Luochen Zhao, Sum expressions for Kubota-Leopoldt $p$-adic $L$-functions, Proceedings of the Edinburgh Mathematical Society 65 (2022), no. 2, 460–479.
