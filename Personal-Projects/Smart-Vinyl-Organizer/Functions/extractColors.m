%[text] ### Función para extraer los 5 colores predominantes y porcentajes de las imagenes

function [colores, porcentajes] = extractColors(img)

% EXTRACTCOLORS
% Extrae los 5 colores predominantes de cada imagen mediante K-means en el espacio CIELAB.

%%\ PARAMETROS

K = 5;                  % Numero de colores
n = numel(img);         % Numero de imagenes

% Reservar memoria
colores = zeros(n,K,3);
porcentajes = zeros(n,K);

rng(1); % Reproducibilidad, evita que los resultados varien dependiendo del run

%%\ ANALIZAR CADA IMAGEN
for i = 1:n

    % 1. Convertir imagen a double
    I = im2double(img{i});

    % 2. Redimensionar
    I = imresize(I,[128 128]);

    % 3. Convertir RGB a CIELAB
    I_lab = rgb2lab(I);

    % 4. Convertir imagen en matriz de pixeles para poderle aplicar los k-means
    Xpixeles = reshape(I_lab,[],3);

    % 5. Aplicar K-means
    [idx,C] = kmeans(Xpixeles,K, 'Replicates',3, 'MaxIter',200);

    % 6. Calcular porcentaje de cada color
    frecuencias = accumarray(idx,1,[K 1]);

    prop = frecuencias/numel(idx);

    % 7. Ordenar colores por importancia
    [prop,orden] = sort(prop,'descend');

    C = C(orden,:);

    % 8. Guardar resultados
    colores(i,:,:) = C;

    porcentajes(i,:) = prop';

    fprintf('Imagen %d/%d analizada\n',i,n);

end

disp('Extraccion de colores completada');

end


%[appendix]{"version":"1.0"}
%---
