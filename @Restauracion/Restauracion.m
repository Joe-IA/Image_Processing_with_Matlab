classdef Restauracion
    methods(Static)
        % Ruido gausseano
        function gauss = ruidoGaussiano(mat, media, devStd)
            [M N] = size(mat);
            gauss = imnoise2("gaussian", M, N, media, devStd);
        end

        % Sal y pimienta
        function SyP = salYPimienta(mat, pSal, pPimienta)
            [M N] = size(mat);
            SyP = imnoise2("salt & pepper", M, N, pSal, pPimienta);
        end

        % Patron
        function patron = patronPeriodico(mat, c1, c2, c3, c4)
            C = [c1 c2; c3 c4];
            [M N] = size(mat);
            [n, R, S] = imnoise(M, N, C);
            n = mat2gray(n);
            patron = mat2gray(imdouble(mat) + n);
        end

        % Movimiento
        function mov = movimiento(mat, x, th)
            H = fspecial("motion", x, th);
            mov = imfilter(mat, H, "replicate");
        end

    end

end