classdef Color
    methods(Static)

        % CMY
        function matrizCym = CMY(mat)
            matrizCym = imcomplement(mat);
        end

        % HSI (H)
        function matrizH = HSI_H(mat)
            matrizHSI = rgb2hsi(mat);
            matrizH = matrizHSI(:, :, 1);
        end

        % Reduccion de colores
        function matrizReducida = reducirColores(mat, numColores)
            [g map] = rgb2ind(mat, numColores);
            matrizReducida = g;
        end

        % Gris mapa de colores Calor
        function mapaColor = mapaColoresCalor(mat)
            mat = rgb2gray(mat)
            mapa = colormap("hot");
            mapaColor = ind2rgb(mat, mapa)
        end

        % Gris mapa de colores Amarillo
        function mapaColor = mapaColoresAmarillo(mat)
            mapa1 = zeros(217, 3)
            mapa2 = ones(38, 3)
            mapa2(:, 3) = 0;
            mapa = [mapa1; mapa2]
            mapaColor = ind2rgb(mat, mapa)
        end

        % Histigrama rgb
        function histograma = histogramaRGB(mat)
            rojo = mat(:,:,1);
            verde = mat(:,:,2);
            azul = mat(:,:,3);
            [yRojo, x] = imhist(rojo);
            [yVerde, ~] = imhist(verde);
            [yAzul, ~] = imhist(azul);
            fig = figure('Visible', 'off');
            plot(x, yRojo, 'R', x, yVerde, 'G', x, yAzul, 'B');
            legend('Rojo', 'Verde', 'Azul');
            frame = getframe(fig);
            histograma = frame.cdata;
            close(fig);
        end
    end
end