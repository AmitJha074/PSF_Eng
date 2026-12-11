%Simulated annealing
ObjectiveFunction = @CRB;
startingPoint = [0 0];
lb = [-pi -pi]; %lower bound 
ub = [pi pi]; % upper bound
rng default % For reproducibility
[x,fval,exitFlag,output] = simulannealbnd(ObjectiveFunction,startingPoint,lb,ub); % x marks the spot - the optimization result