clear all;
close all;
clc;
frames=160;
vid = videoinput('macvideo','1', "YCbCr422_1280x720");
flushdata(vid);
set(vid,'ReturnedColorSpace','rgb');
set(vid,'TriggerRepeat',Inf);
vid.FrameGrabInterval = 5;
vid_src = getselectedsource(vid);
set(vid_src,'Tag','motion detection setup');
start(vid);

algorithm = Algorithm.C_Mapa1;

while(vid.FramesAcquired<=frames)
  data = getdata(vid,1);
  data = imresize(data,0.5);
  c1 = 1;
  c2 = 1;
  c3 = 1;
  c4 = 1;
  switch algorithm
      case Algorithm.PE_Color
          g = ProcesamientoEspacial.color(data);
      case Algorithm.PE_Gris
          g = ProcesamientoEspacial.gris(data);
      case Algorithm.PE_Negativo 
          g = ProcesamientoEspacial.negativo(data);
      case Algorithm.PE_Gamma
          g = ProcesamientoEspacial.gamma(data, c1);
      case Algorithm.PE_Histograma
          g = ProcesamientoEspacial.histograma(data);
      case Algorithm.PE_HistEq
          g = ProcesamientoEspacial.histEqualizado(data);
      case Algorithm.PE_EqAdapt
          g = ProcesamientoEspacial.histEqualizadoAdapt(data);
      case Algorithm.PE_FiltroPromedio
          g = ProcesamientoEspacial.filtroPromedio(data);
      case Algorithm.PE_FiltroLapiz
          g = ProcesamientoEspacial.filtroEfectoLapiz(data);
      case Algorithm.PE_TV
          g = ProcesamientoEspacial.efectoTV(data, c1);
      case Algorithm.PE_Espejo
          g = ProcesamientoEspacial.espejo(data);
      case Algorithm.PF_Espectro
          g = ProcesamientoFrecuencial.espectro(data);
      case Algorithm.R_Gaussiano
          g = Restauracion.ruidoGaussiano(data, c1, c2);
      case Algorithm.R_SalYPimienta
          g = Restauracion.salYPimienta(data, c1, c2);
      case Algorithm.R_Patron
          g = Restauracion.patronPeriodico(mat, c1, c2, c3, c4);
      case Algorithm.R_Movimiento
          g = Restauracion.movimiento(data, c1, c2);
      case Algorithm.C_CMY
          g = Color.CMY(data);
      case Algorithm.C_HSI
          g = Color.HSI_H(data);
      case Algorithm.C_Reduccion
          g = Color.reducirColores(data, c1);
      case Algorithm.C_Mapa1
          g = Color.mapaColoresCalor(data);
      case Algorithm.C_Mapa2
          g = Color.mapaColoresAmarillo(data);
      case Algorithm.C_HISTRGB
          g = Color.histogramaRGB(data);
  end
  imshow(g);
end

stop(vid);
clear vid;
  
