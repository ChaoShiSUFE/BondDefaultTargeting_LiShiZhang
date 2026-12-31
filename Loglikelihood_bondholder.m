function f = Loglikelihood_bondholder(theta,y)
% This function is to evaluate the log-likelihood function 
% for the UIB bondholder features
% the parameter theta = [gamma1,gamma2,gamma3] is a 24 dimensional vector
% the variable y is also a 24 dimensional vector

gamma1 = theta(1:4);
gamma2 = theta(5:21);
gamma3 = theta(22:24);

Likelihood_gamma1 = prod(gamma1.^y(1:3));
Likelihood_gamma2 = prod(gamma2.^y(4:34))*prod((1-gamma2).^(1-y(4:34)));
Likelihood_gamma3 = exp(-sum(gamma3))*prod(gamma3.^y(35:37))/(factorial(y(35))*factorial(y(36))*factorial(y(37)));

f = log(Likelihood_gamma1)+log(Likelihood_gamma2)+log(Likelihood_gamma3);
