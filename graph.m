% To generate the factor graph from the sample data
% Each edge connects one UIB issuer and one bondholder
% There are 200 UIB issuers and 10,000 bondholders in the sample data
% The sample data shows 5,000 records of loans with detailed information

Edge = zeros(200,10000);

A = readmatrix('Loan_records.csv');

for k=1:5000
    i = A(k,2);
    j = A(k,3);
    Edge(i,j) = 1;
end

writematrix(Edge, 'graph.csv'); %Save the graph structure to an excel file