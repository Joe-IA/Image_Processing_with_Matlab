classdef ProcesamientoEspacial
    methods(Static)

        % Color
        function matrizOriginal = color(mat)
            matrizOriginal = mat;
        end

        % Gris
        function matrizGris = gris(mat)
            matrizGris = rgb2gray(mat);
        end
        
        % Negativo
        function matrizNegativa = negativo(mat)
            matrizNegativa = imadjust(mat, [0 1], [1 0])
        end

        % Gamma
        function matrizGamma = gamma(mat, c)
            matrizGamma = f.^c;
        end

        % Histograma
        function hist = histograma(mat)
            hist = imhist(mat)
        end

        % Ecualizacion de histograma
        function eqhist = histEqualizado(mat)
            eqhist = histeq(mat)
        end

        % Ecualizacion adaptativa
        function eqad = histEqualizadoAdapt(mat)
            eqad = adapthisteq(mat)
        end
        
        % Filtro promedio
        function matrizPromedio = filtroPromedio(mat)
            mask = (1/16) * [1 2 1; 2 4 2; 1 2 1];
            matrizPromedio = imfilter(mat, mask, "replicate");
        end

        % Filtro efecto lapiz
        function matrizLapiz = filtroEfectoLapiz(mat)
            mask = [-1 -1 -1 -1 -1; -1 -2 -2 -2 -1; -1 -2 34 -2 -1; -1 -2 -2 -2 -1; -1 -1 -1 -1 -1];
            matrizLapiz = imfilter(mat, mask, "replicate");
        end

        % Efecto TV Liverpool
        function matrizReplicada = efectoTV(mat, num)
            matrizReplicada = repmat(mat, num, num, 1);
            end
        
        % Espejo
        function matrizReflejada = espejo(mat)
            matrizReflejada = fliplr(mat);
        end

    end
end