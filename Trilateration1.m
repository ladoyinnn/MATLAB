clearvars
clc
% Define the triangles and side lengths
 triangles = {
{'A3', 'A2', 'A1'};
{'A1', 'A2', 'A7'};
{'A3', 'A1', 'A9'};
{'A9', 'A1', 'A10'};
{'A1', 'A7', 'A10'};
{'A10', 'A7', 'A11'};
{'A10', 'A11', 'A12'};
{'A12', 'A11', 'A13'};
{'A13', 'A11', 'A14'};
{'A13', 'A14', 'A16'};
{'A13', 'A16', 'A15'};
{'A12', 'A13', 'A15'};
{'A15', 'A16', 'A17'};
{'A17', 'A16', 'A19'};
{'A15', 'A17', 'A18'};
{'A18', 'A17', 'A19'};
{'A19', 'A16', 'A22'};
{'A19', 'A22', 'A21'};
{'A18', 'A19', 'A21'};
{'A21', 'A22', 'A23'};
{'A23', 'A22', 'A25'};
{'A25', 'A22', 'A29'};
{'A23', 'A25', 'A26'};
{'A26', 'A25', 'A28'};
{'A25', 'A29', 'A28'};
{'A28', 'A29', 'A30'};
{'A28', 'A30', 'A32'};
{'A26', 'A28', 'A27'};
{'A21', 'A23', 'A24'};
{'A24', 'A23', 'A27'};
{'A23', 'A26', 'A24'};
{'A32', 'A30', 'A31'};
{'A32', 'A31', 'A33'};
{'A32', 'A33', 'A34'};
{'A34', 'A33', 'A35'};
{'A32', 'A34', 'A27'};
{'A34', 'A35', 'A36'};
{'A36', 'A35', 'A38'};
{'A36', 'A38', 'A37'};
{'A38', 'A35', 'A39'};
{'A38', 'A39', 'A42'};
{'A36', 'A37', 'A45'};
{'A42', 'A39', 'A43'};
{'A42', 'A43', 'A46'};
{'A45', 'A37', 'A42'};
{'A45', 'A42', 'A46'};
{'A43', 'A39', 'A40'};
{'A39', 'A40', 'A43'};
{'A43', 'A40', 'A49'};
{'A49', 'A40', 'A50'};
};

sides = [
14535.44407	,	10702.05081	,	12039.0207	;
10702.05081	,	10460.07175	,	12319.48274	;
12039.0207	,	24860.89002	,	28338.8297	;
24860.89002	,	32679.92733	,	23120.36265	;
12319.48274	,	34637.2513	,	32679.92733	;
34637.2513	,	33494.48138	,	43202.66349	;
43202.66349	,	28748.84453	,	34865.61644	;
28748.84453	,	26928.32811	,	18540.29983	;
26928.32811	,	29789.01295	,	18722.43066	;
18722.43066	,	30180.1795	,	37523.79996	;
37523.79996	,	30782.54893	,	28643.43406	;
18540.29983	,	28643.43406	,	36346.56063	;
30782.54893	,	21636.92615	,	15178.04107	;
21636.92615	,	44451.61269	,	36488.74511	;
15178.04107	,	32573.42207	,	33700.59073	;
32573.42207	,	36488.74511	,	39920.22657	;
44451.61269	,	72929.1176	,	30311.51943	;
30311.51943	,	48518.23389	,	51740.54823	;
39920.22657	,	51740.54823	,	47015.98389	;
48518.23389	,	35714.21346	,	31215.69437	;
35714.21346	,	35993.40888	,	23255.61783	;
35993.40888	,	48943.20431	,	17536.79217	;
23255.61783	,	43160.23131	,	40032.09806	;
43160.23131	,	42049.73093	,	17409.44028	;
17536.79217	,	39847.61624	,	42049.73093	;
39847.61624	,	50156.8457	,	23689.6495	;
23689.6495	,	27672.95023	,	25576.69001	;
17409.44028	,	26719.507	,	17375.12754	;
31215.69437	,	41128.57055	,	35766.41355	;
41128.57055	,	56049.92527	,	42383.42453	;
40032.09806	,	38708.41747	,	41128.57055	;
27672.95023	,	15179.31307	,	18193.75702	;
18193.75702	,	24607.1598	,	25694.27058	;
25694.27058	,	42552.00997	,	36919.24532	;
42552.00997	,	34392.01031	,	39092.3306	;
36919.24532	,	30852.51846	,	19812.66891	;
39092.3306	,	35860.04069	,	19493.72814	;
35860.04069	,	30661.94286	,	31566.98646	;
31566.98646	,	18310.93453	,	35122.88116	;
30661.94286	,	38513.76584	,	28518.41957	;
28518.41957	,	35750.99415	,	24265.808	;
35122.88116	,	33489.74834	,	61797.88883	;
35750.99415	,	54522.827	,	38880.29778	;
38880.29778	,	33886.40502	,	44089.15996	;
33489.74834	,	15133.12489	,	33094.48726	;
33094.48726	,	44089.15996	,	27578.6547	;
54522.827	,	42785.89658	,	47879.07317	;
42785.89658	,	47879.07317	,	54522.827	;
47879.07317	,	95079.69615	,	52117.07501	;
95079.69615	,	119745.5726	,	31778.1327	;
];

% Number of triangles
num_triangles = size(sides, 1);

% Preallocate arrays for angles
angles = zeros(num_triangles, 3);

% Given initial angle (example: 59.8826 degrees)
initial_angle = 46.32608823;

% Loop through each triangle
for i = 1:num_triangles
    % Get the sides of the current triangle
    a = sides(i, 1);
    b = sides(i, 2);
    c = sides(i, 3);
    
    % Apply the formula to calculate angles
    if i == 1
        % For the first triangle, use the given initial angle
        angle_opposite_b = initial_angle; % Angle opposite to side b-c
        
        % Calculate the other two angles using the Law of Cosines
        angle_opposite_a = acosd((b^2 + c^2 - a^2) / (2 * b * c)); % Angle opposite to side a-c
        angle_opposite_c = acosd((a^2 + b^2 - c^2) / (2 * a * b)); % Angle opposite to side a-b
        
        % Store the angles in the matrix following the order of side opposite
        angles(i, :) = [angle_opposite_b, angle_opposite_c, angle_opposite_a];
    else
        % For subsequent triangles, calculate all angles using the Law of Cosines
        angle_opposite_a = acosd((b^2 + c^2 - a^2) / (2 * b * c)); % Angle opposite to side b-c
        angle_opposite_b = acosd((a^2 + c^2 - b^2) / (2 * a * c)); % Angle opposite to side a-c
        angle_opposite_c = acosd((a^2 + b^2 - c^2) / (2 * a * b)); % Angle opposite to side a-b
        
        % Store the angles in the matrix following the order of side opposite
        angles(i, :) = [angle_opposite_b, angle_opposite_c, angle_opposite_a];
    end
end

% Initial azimuth of line AB (in degrees)
initialAzimuth = 66.5733;
firstElement = triangles{1}{1}; % This gets 'K352'
secondElement = triangles{1}{2}; %This get 'k344'


% Calculate the azimuths for all triangles
azimuths = calculateAzimuthsForTriangles(initialAzimuth, triangles, angles);
%Calculating LAtitude and departure
azimuths_radians = deg2rad(azimuths);
% Calculate Latitude
num_triangles = length(triangles);
LLatitude = zeros(num_triangles, 3); % Adjust matrix size as needed
DDeparture = zeros(num_triangles, 3);
for i = 1:num_triangles
    angle = azimuths_radians(i, :);
    side = sides(i, :);
    
    LLatitude(i, 1) = side(1) * cos(angle(1));
    DDeparture(i,1) = side(1) * sin(angle(1));
    LLatitude(i, 2) = side(2) * cos(angle(2));
    DDeparture(i,2) = side(2) * sin(angle(2));
    LLatitude(i, 3) = side(3) * cos(angle(3));
    DDeparture(i,3) = side(3) * sin(angle(3));
end

% Number of triangles
    num_triangles = size(LLatitude, 1);
    initial_Xcoordinate = 509403.08417425;
    initial_Ycoordinate = 1386167.97862025;
    initial_X2coordinate = 522740.36737281;
    initial_Y2coordinate = 1391946.90682416;
% Initialize x-coordinate matrix and dictionary for coordinates
X_cord_later = zeros(num_triangles, 3);
Y_cord_later = zeros(num_triangles, 3);
X_cord_later(1, 1) = initial_Xcoordinate;
Y_cord_later(1, 1) = initial_Ycoordinate;
X_cord_later(1, 2) = initial_X2coordinate;
Y_cord_later(1, 2) = initial_Y2coordinate;

% Initialize dictionary to store coordinates
station_coords = containers.Map('KeyType', 'char', 'ValueType', 'any');

% Store the initial coordinates
station_coords(triangles{1}{1}) = [initial_Xcoordinate, initial_Ycoordinate];
station_coords(triangles{1}{2}) = [initial_X2coordinate, initial_Y2coordinate];

% Populate the x-coordinate matrix for the first triangle
for i =1
    for j = 3
    X_cord_later(1, j) = X_cord_later(1, j-1) + DDeparture(1, j-1);
    Y_cord_later(1, j) = Y_cord_later(1, j-1) + LLatitude(1, j-1);
    % Update dictionary
    station_coords(triangles{1}{j}) = [X_cord_later(1, j), Y_cord_later(1, j)];
    end
end


% Populate the x-coordinate matrix for the subsequent triangles
for i = 2:num_triangles
    for j = 1:3
        current_station = triangles{i}{j};
        
        if isKey(station_coords, current_station)
            % If the station already exists, use its stored coordinates
            coords = station_coords(current_station);
            X_cord_later(i, j) = coords(1);
            Y_cord_later(i, j) = coords(2);
        else
            if j == 1
                % Search previous triangles for the same station
                found = false;
                for k = 1:i-1
                    for l = 1:3
                        if strcmp(triangles{k}{l}, current_station)
                            X_cord_later(i, j) = X_cord_later(k, l);
                            Y_cord_later(i, j) = Y_cord_later(k, l);
                            found = true;
                            break;
                        end
                    end
                    if found
                        break;
                    end
                end
                
                if ~found
                    % Calculate new coordinates
                    X_cord_later(i, j) = X_cord_later(i, 3) + DDeparture(i, 3);
                    Y_cord_later(i, j) = Y_cord_later(i, 3) + LLatitude(i, 3);
                end
                
                % Store new coordinates in the dictionary
                station_coords(current_station) = [X_cord_later(i, j), Y_cord_later(i, j)];
            else
                % Calculate subsequent vertices based on the previous vertex
                X_cord_later(i, j) = X_cord_later(i, j-1) + DDeparture(i, j-1);
                Y_cord_later(i, j) = Y_cord_later(i, j-1) + LLatitude(i, j-1);
                
                % Store the calculated coordinates in the dictionary
                station_coords(current_station) = [X_cord_later(i, j), Y_cord_later(i, j)];
            end
        end
    end
end



% Display the x-coordinates
disp('X-coordinates of the vertices:');
disp(X_cord_later);
disp('Y-coordinates of the vertices:');
disp(Y_cord_later);


%Plot
figure;
hold on;
for i = 1:length(triangles)
    % Get coordinates of the current triangle
    tri_x = X_cord_later(i, :);
    tri_y = Y_cord_later(i, :);
    
 % Plot the triangle edges in green
    plot([tri_x, tri_x(1)], [tri_y, tri_y(1)], 'g-', 'LineWidth', 0.8); % 'g-' for green lines
    
    % Plot the vertices with blue circles (only outline, not filled)
    plot(tri_x, tri_y, 'bo', 'MarkerEdgeColor', 'b', 'MarkerFaceColor', 'none'); % 'bo' for blue outline, no fill
    
    % Add labels
    for j = 1:3
        text(tri_x(j), tri_y(j), triangles{i}{j}, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
    end
end
hold off;

% Set axis properties
axis equal;
xlabel('X Coordinate');
ylabel('Y Coordinate');
title('Trilateration Network');
grid off;


function azimuths = calculateAzimuthsForTriangles(initialAzimuth, triangles, internalAngles)
    % initialAzimuth: azimuth of the first line (in degrees)
    % triangles: cell array of triangles defined by their vertices
    % internalAngles: matrix of internal angles of the triangles (in degrees)
    
    numTriangles = size(triangles, 1);
    azimuths = zeros(numTriangles, 3);
    reverseAzimuths = containers.Map('KeyType', 'char', 'ValueType', 'double');
    
    % Function to create a key for a station pair
    createKey = @(firstElement, secondElement) sprintf('%s%s', firstElement, secondElement);
    
    % Initialize azimuth for the first triangle
    firstTriangle = triangles{1}; % Correct indexing for cell array
    azimuths(1, 1) = initialAzimuth;
    azimuths(1, 2) = mod(azimuths(1, 1) + 180 - internalAngles(1, 2), 360);
    azimuths(1, 3) = mod(azimuths(1, 2) + 180 - internalAngles(1, 3), 360);

    % Store azimuths and reverse azimuths for the first triangle
    storeAzimuths(firstTriangle, azimuths(1, :), reverseAzimuths, createKey);
    
    % Loop over each subsequent triangle to calculate the azimuths
    for i = 2:numTriangles
        currentTriangle = triangles{i}; % Correct indexing for cell array
        
        for j = 1:3
            % Access elements correctly
            pair = createKey(currentTriangle{j}, currentTriangle{mod(j, 3) + 1});
            reversePair = createKey(currentTriangle{mod(j, 3) + 1}, currentTriangle{j});
            
            if isKey(reverseAzimuths, pair)
                azimuths(i, j) = reverseAzimuths(pair);
            elseif isKey(reverseAzimuths, reversePair)
                azimuths(i, j) = reverseAzimuths(reversePair);
            else
        azimuths(i, j) = mod(azimuths(i, mod(j-2,3)+1) + 180 - internalAngles(i, j), 360);
            end
        end
        
       
        % Store azimuths and reverse azimuths for the current triangle
        storeAzimuths(currentTriangle, azimuths(i, :), reverseAzimuths, createKey);
    end
end

function storeAzimuths(triangle, azimuthValues, reverseAzimuths, createKey)
    for k = 1:3
        % Access elements correctly
        pair = createKey(triangle{k}, triangle{mod(k, 3) + 1});
        reversePair = createKey(triangle{mod(k, 3) + 1}, triangle{k});
        
        reverseAzimuth = calculateReverseAzimuth(azimuthValues(k));
        reverseAzimuths(pair) = azimuthValues(k);
        reverseAzimuths(reversePair) = reverseAzimuth;
    end
end

function reverseAzimuth = calculateReverseAzimuth(azimuth)
    if azimuth < 180
        reverseAzimuth = azimuth + 180;
    else
        reverseAzimuth = azimuth - 180; 
    end
end