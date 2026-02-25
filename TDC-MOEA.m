classdef AAA < ALGORITHM
% <2025> <multi/many> <real/integer/label/binary/permutation> <constrained/none>
    methods
        function main(Algorithm,Problem)
            Population = Problem.Initialization();
            while Algorithm.NotTerminated(Population)
                Offspring  = OperatorGA(Problem,Population);
                Population = EnvironmentalSelection([Population,Offspring],Problem);
            end
        end
    end
end