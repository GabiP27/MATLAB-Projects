Ordenar vinilos usando Machine Learning
Buscar y guardar archivos
clear all; clc; close all

% Leer todas las imágenes de la carpeta
carpeta = fullfile('..','Data','Imagenes');

archivos = [dir(fullfile(carpeta,'*.jpg'));
    dir(fullfile(carpeta,'*.jpeg'));
    dir(fullfile(carpeta,'*.png'))];

n = numel(archivos);
img = cell(n,1);

for i = 1:n

    % Leer imagen original
    imagen = imread(fullfile(carpeta,archivos(i).name));

    % Convertir escala de grises a RGB, hace que tenga la misma cantidad de
    % valores que tiene una imagen en RGB repitiendo el valor
    if size(imagen,3) == 1
        imagen = repmat(imagen,1,1,3);
    end

    % Guardar imagen en memoria
    img{i} = imagen;

    fprintf('Imagen %d cargada: %s\n',i,archivos(i).name);
end

% Guardamos los datos conseguidos
save(fullfile(carpeta,'Imagenes_original.mat'), 'img','archivos')

Preparación de las imagenes SOLO MIRAMOS 1/5 PARTE DEL LADO DERECHO
Function
% Creamos vector de datos de las imagenes
Xorig = zeros(1,6);

%% EXTRAER COLORES PREDOMINANTES
addpath(fullfile('..','Functions'));

% Ejecutar funcion (guardada en Functions en los archivos de la carpeta principal)
% Extraer colores solamente de la parte derecha visible
img_visible = cell(n,1);
visible = 0.2;
% Escoger lado del vinilo que se va a ver 1 = derecho, 0 = izquierdo
lado = 1;
for i = 1:n
    [~,ancho,~] = size(img{i});
    if lado == 1
    inicio = floor(ancho*(1-visible))+1;
    else
    inicio = floor(ancho*(visible))+1;
    end

    img_visible{i} = img{i}(:,inicio:end,:);
end

[colores, porcentajes] = extractColors(img_visible);

% Guardar resultados
save(fullfile(carpeta,'Colores_extraidos.mat'),'colores','porcentajes');

disp('Datos cromaticos guardados');

Ordenamos datos
for i = 1:n

% Convertimos RGB a valores entre 0 y 1 
    I = im2double(img{i});

% Cambiamos a RGB
    I_CIELAB = rgb2lab(I);
    for j = 1:3
        canal = I_CIELAB(:, :, j);
        Xorig(i, j) = mean(canal(:));
        Xorig(i, j+3) = std(canal(:));
    end
end
% Normalizamos para solamente tener valores entre 0 y 1
X = zscore(Xorig);
Nombres_vinilos = strings(n, 1);
Nombres_bandas = strings(n, 1);

disp('Datos preparados para el Machine Learning')

Crear tabla con artistas y sus respectivos albums (solamente visual)
for i = 1:n
    Nombres_vinilos(i) = extractBetween(archivos(i).name, '_', '_');
    Despues_ = extractAfter(archivos(i).name, '_');
    Nombres_bandas(i) = extractBetween(Despues_, '_', '.');
end

% Obtener artistas sin repetir (hay varios archivos del mismo artista)
Bandas_unicas = unique(Nombres_bandas,'stable');


% Crear una columna para los vinilos
Vinilos_tabla = strings(length(Bandas_unicas),1);

for i = 1:length(Bandas_unicas)
    % Buscar la posición del album
    idx = Nombres_bandas == Bandas_unicas(i);
    Vinilos_tabla(i) = strjoin(Nombres_vinilos(idx), ',');

end

% Mostrar tabla
tabla_banda_album = table(Bandas_unicas, Vinilos_tabla, 'VariableNames', {'Banda', 'Album'});
disp(tabla_banda_album)

% Guardar datos preparados
save(fullfile(carpeta, "Datos_preparados_ML"), 'Xorig', 'X', 'Nombres_vinilos', 'Nombres_bandas', 'tabla_banda_album')


Buscamos los colores predominantes con la función

figure('Name','Paletas de colores de los vinilos');

tiledlayout(n,2,'TileSpacing','compact','Padding','compact');

for i = 1:n

    % Portada original
    nexttile;
    imshow(img{i});
    title(Nombres_vinilos(i),'Interpreter','none');

    % Extraer los cinco colores
    paleta = squeeze(colores(i,:,:));

    % Convertir de CIELAB a RGB
    paletaRGB = lab2rgb(reshape(paleta,1,5,3));

    % Representar los colores en bloques grandes
    nexttile;
    imshow(repelem(paletaRGB,80,60,1));

    title('Colores predominantes');

end


Creamos una matriz de distancias entre vinilos para después ordenar

% MATRIZ DE DISTANCIAS ENTRE VINILOS

D = zeros(n,n);

for i = 1:n
    for j = i+1:n

        % Colores y porcentajes de cada portada
        coloresA = squeeze(colores(i,:,:));
        coloresB = squeeze(colores(j,:,:));

        pesosA = porcentajes(i,:);
        pesosB = porcentajes(j,:);

        % Distancias entre todos los pares de colores
        distancias = zeros(5,5);

        for a = 1:5
            for b = 1:5
                distancias(a,b) = sqrt(sum( ...
                    (coloresA(a,:) - coloresB(b,:)).^2));
            end
        end

        % Color más parecido de la otra portada
        minimaA = min(distancias,[],2)';
        minimaB = min(distancias,[],1);

        % Distancia ponderada y simétrica
        distanciaAB = sum(pesosA .* minimaA);
        distanciaBA = sum(pesosB .* minimaB);

        D(i,j) = (distanciaAB + distanciaBA)/2;
        D(j,i) = D(i,j);

    end
end

% Visualizar la matriz
figure
imagesc(D);
colorbar;
axis equal tight;
xlabel('Vinilo');
ylabel('Vinilo');
title('Matriz de distancias cromáticas');


Optimizamos el orden de la matriz
% OPTIMIZACION DEL ORDEN DE LOS VINILOS

mejorCoste = inf;
mejorOrden = [];

% Probar todos los vinilos como punto de partida
for inicio = 1:n

    visitado = false(1,n);
    orden = zeros(1,n);

    orden(1) = inicio;
    visitado(inicio) = true;

    % ALGORITMO DEL VECINO MAS CERCANO
    for k = 2:n

        actual = orden(k-1);
        candidatos = find(~visitado);

        [~,posicion] = min(D(actual,candidatos));

        siguiente = candidatos(posicion);

        orden(k) = siguiente;
        visitado(siguiente) = true;

    end

    % MEJORA DEL ORDEN MEDIANTE 2-OPT
    [orden,coste] = mejorar2opt(D,orden);

    if coste < mejorCoste
        mejorCoste = coste;
        mejorOrden = orden;
    end

end

%% MATRIZ DE DISTANCIAS ORDENADA

D_ordenada = D(mejorOrden, mejorOrden);

figure('Name','Matriz de distancias ordenada');

imagesc(D_ordenada);
colorbar;
axis equal tight;

xlabel('Posición del vinilo');
ylabel('Posición del vinilo');
title('Matriz de distancias cromáticas ordenada');

xticks(1:n);
yticks(1:n);

xticklabels(string(mejorOrden));
yticklabels(string(mejorOrden));

% RESULTADOS
disp('Orden optimizado:');
disp(mejorOrden);

disp('Distancia cromatica total:');
disp(mejorCoste);

Representación de los vinilos ordenados
% VISUALIZACION DEL ORDEN OPTIMIZADO

figure('Name','Orden optimizado de vinilos');

filas = ceil(n/4);
tiledlayout(filas,4,'TileSpacing','compact');

for i = 1:n

    nexttile;

    imshow(img{mejorOrden(i)});

    title("Posicion " + string(i));

end

%% Visualización de vinilos solapados

% VISUALIZACION DEL ORDEN OPTIMIZADO EN UNA ESTANTERIA

alto = 256;
ancho = 256;

desplazamiento = round(ancho*visible);
ancho_total = ancho + (n-1)*desplazamiento;

img_final = uint8(255*ones(alto,ancho_total,3));

% Dibujar de derecha a izquierda
for i = n:-1:1

    portada = imresize(img{mejorOrden(i)},[alto ancho]);
    portada = im2uint8(portada);

    x_inicio = 1+(i-1)*desplazamiento;
    x_final = x_inicio+ancho-1;

    img_final(:,x_inicio:x_final,:) = portada;

end

figure('Name','Smart Vinyl Organizer - Vinyl Shelf', ...
    'Units','normalized', ...
    'Position',[0.05 0.25 0.90 0.50]);

imshow(img_final,'InitialMagnification','fit');

title('Optimized Vinyl Collection','FontSize',16);

Función para optimizar el orden
function [orden,coste] = mejorar2opt(D,orden)

n = length(orden);

coste = sum(D(sub2ind(size(D), ...
    orden(1:end-1),orden(2:end))));

mejora = true;

while mejora

    mejora = false;
    mejorCoste = coste;
    mejorOrden = orden;

    for i = 1:n-1
        for j = i+1:n

            nuevoOrden = orden;

            nuevoOrden(i:j) = fliplr(nuevoOrden(i:j));

            nuevoCoste = sum(D(sub2ind(size(D), ...
                nuevoOrden(1:end-1),nuevoOrden(2:end))));

            if nuevoCoste < mejorCoste - 1e-10

                mejorCoste = nuevoCoste;
                mejorOrden = nuevoOrden;

            end

        end
    end

    if mejorCoste < coste - 1e-10

        orden = mejorOrden;
        coste = mejorCoste;
        mejora = true;

    end

end

end


