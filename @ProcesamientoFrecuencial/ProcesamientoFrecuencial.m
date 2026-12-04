classdef ProcesamientoFrecuencial
    methods(Static)
        function espect = espectro(mat)
            PD = paddedsize(size(mat));
            F = fft2(mat, PD(1), PD(2));
            Fc = fftshift(F);
            espect = abs(log(1+Fc)); 
        end
    end
end