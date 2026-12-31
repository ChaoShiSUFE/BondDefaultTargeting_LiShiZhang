function f = Loglikelihood_issuer(theta,x)
% This function is to evaluate the log-likelihood function 
% for the UIB issuer features
% the parameter theta = [eta1,eta2,eta3] is a 37 dimensional vector
% the variable x is also a 37 dimensional vector

eta1 = theta(1:3);
eta2 = theta(4:34);
eta3 = theta(35:37);

Likelihood_eta1 = eta1.^x(1:3);
Likelihood_eta2 = eta2.^x(4:34);
Likelihood_eta3 = exp(-sum(eta3))*prod(eta3.^x(35:37))/(factorial(x(35))*factorial(x(36))*factorial(x(37)));

f = log(Likelihood_eta1)+log(Likelihood_eta2)+log(Likelihood_eta3);
