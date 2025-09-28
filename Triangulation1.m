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


    %Triangulation

    % Define the structure with triangle connections
    % Define the angles in degrees for each triangle
 angles_deg = [46.32608823	,	54.45298134	,	79.22093043	;
53.4883394	,	71.19303218	,	55.31862842	;
61.08092718	,	93.8398814	,	25.07919143	;
85.77782121	,	44.87471843	,	49.34746036	;
88.57613034	,	70.59599814	,	20.82787152	;
49.48406232	,	78.68758946	,	51.82834822	;
41.52008755	,	53.50621273	,	84.97369972	;
65.3208562	,	38.72752386	,	75.95161994	;
79.23833654	,	38.12996775	,	62.63169571	;
52.89129832	,	97.45685383	,	29.65184786	;
53.42459561	,	48.35417554	,	78.22122885	;
51.20751824	,	98.49414959	,	30.29833216	;
40.57266582	,	27.14578081	,	112.2815534	;
96.41279372	,	54.65943104	,	28.92777524	;
72.64983256	,	80.94201417	,	26.40815326	;
59.41608272	,	70.36363873	,	50.22027855	;
154.0903223	,	10.46361113	,	15.44606655	;
66.67696523	,	78.31472021	,	35.00831456	;
72.52784125	,	60.08465867	,	47.38750008	;
47.33224843	,	39.99188898	,	92.67586258	;
71.72809438	,	37.84522076	,	70.42668487	;
128.8778953	,	16.19685147	,	34.92525321	;
81.33274315	,	66.4814076	,	32.18584925	;
74.65381618	,	23.53180796	,	81.81437586	;
70.68220426	,	84.77843935	,	24.53935639	;
101.1991338	,	27.60139938	,	51.19946681	;
68.2229771	,	59.12506202	,	52.65196087	;
100.3747219	,	39.76552842	,	39.8597497	;
75.42017433	,	57.31166548	,	47.26816019	;
24.2016499	,	89.83464724	,	65.96370286	;
56.95163441	,	62.95096545	,	60.09740014	;
30.63693907	,	37.64711181	,	111.7159491	;
65.63607879	,	72.02436818	,	42.33955303	;
83.56745555	,	59.56045053	,	36.87209392	;
49.6037538	,	59.95875168	,	70.43749452	;
56.676168	,	32.45157615	,	90.87225585	;
65.9027808	,	29.75107399	,	84.34614521	;
53.63866833	,	56.00269169	,	70.35863998	;
31.29582701	,	85.1297152	,	63.5744578	;
81.11399426	,	47.01951687	,	51.86648887	;
84.85999943	,	42.53306635	,	52.60693422	;
25.10241456	,	128.4790068	,	26.41857859	;
93.77283564	,	45.36164347	,	40.86552088	;
47.70254231	,	74.2305913	,	58.06686639	;
26.26507286	,	75.40993965	,	78.32498749	;
92.76405709	,	38.66694717	,	48.56899574	;
48.86573875	,	57.43981075	,	73.6944505	;
57.43981075	,	73.6944505	,	48.86573875	;
143.8838552	,	18.84974309	,	17.26640166	;
135.2152264	,	10.77461474	,	34.01015891	;
];

    % Convert angles from degrees to radians
    angles_rad = deg2rad(angles_deg);

    % Initialize array to store side lengths
    side_lengths = zeros(length(triangles), 3);

    % Define the initial baseline length for the first triangle
    initial_baseline = 14535.44407;

    % Initialize a map to store the side lengths of each station pair
        side_length_map = containers.Map('KeyType', 'char', 'ValueType', 'double');

    % Initialize previous stations list
    prev_stations = {};

    % Loop through each triangle and calculate side lengths
    for i = 1:length(triangles)
        % Fetch station names for the current triangle
        station1 = triangles{i}{1};
        station2 = triangles{i}{2};
        station3 = triangles{i}{3};

        % Determine the baseline length for the current triangle
        if i == 1
            % Use the given initial baseline for the first triangle
            baseline = initial_baseline;
        else
            % Find the common station and use the previous side length as the baseline
            common_station = intersect(prev_stations, {station1, station2, station3});
            if isempty(common_station)
                error('No matching station found for triangle %d', i);
            else
                % Use the side length from the previous triangles
                common_station_str = common_station{1};
                key1 = createKey(station1, station2);
                key2 = createKey(station2, station3);
                key3 = createKey(station3, station1);

                if isKey(side_length_map, key1)
                    baseline = side_length_map(key1);

                elseif isKey(side_length_map, key2)
                    baseline = side_length_map(key2);
                elseif isKey(side_length_map, key3)
                    baseline = side_length_map(key3);
                else
                    % Debugging output
                    disp('Keys in side_length_map:');
                    disp(keys(side_length_map));
                    disp(['Current triangle: ', station1, '-', station2, '-', station3]);
                    disp('Keys being checked:');
                    disp(key1);
                    disp(key2);
                    disp(key3);
                    error('Baseline not found for common station in previous triangles');
                end
            end
        end

        % Calculate the side lengths using Law of Sines
        A = angles_rad(i, 1);
        B = angles_rad(i, 2);
        C = angles_rad(i, 3);

        sideA = (baseline / sin(C)) * sin(A);
        sideB = (baseline / sin(C)) * sin(B);

        % Store the side lengths in the matrix
        side_lengths(i, :) = [baseline, sideA, sideB];

        % Store the side lengths in the map with symmetric keys
        key1 = createKey(station1, station2);
        key2 = createKey(station2, station3);
        key3 = createKey(station3, station1);

        side_length_map(key1) = baseline;
        side_length_map(key2) = sideA;
        side_length_map(key3) = sideB;

        % Store current triangle's stations as previous for next iteration
        prev_stations = unique([prev_stations, {station1, station2, station3}]);
    end


    %%%%AZimuth Calculation

    % Initial azimuth of line AB (in degrees)
    initialAzimuth = 66.5733   ;
    firstElement = triangles{1}{1}; % This gets 'K352'
    secondElement = triangles{1}{2}; %This get 'k344'

    % Calculate the azimuths for all triangles
    azimuths = calculateAzimuthsForTriangles(initialAzimuth, triangles, angles_deg);
    %Calculating LAtitude and departure
    azimuths_radians = deg2rad(azimuths);
    % Calculate Latitude
    num_triangles = length(triangles);
    Lattitude = zeros(num_triangles, 3); % Adjust matrix size as needed
    Depparture = zeros(num_triangles, 3);
    for i = 1:num_triangles
        angle = azimuths_radians(i, :);
        side = side_lengths(i, :);

        Lattitude(i, 1) = side(1) * cos(angle(1));
        Depparture(i,1) = side(1) * sin(angle(1));
        Lattitude(i, 2) = side(2) * cos(angle(2));
        Depparture(i,2) = side(2) * sin(angle(2));
        Lattitude(i, 3) = side(3) * cos(angle(3));
        Depparture(i,3) = side(3) * sin(angle(3));
    end

    % Number of triangles
    % Number of triangles
    num_triangles = size(Lattitude, 1);
    initial_Xcoordinate = 509403.08417425;
    initial_Ycoordinate = 1386167.97862025;
    initial_X2coordinate = 522740.36737281;
    initial_Y2coordinate = 1391946.90682416;

    % Initialize x-coordinate matrix and dictionary for coordinates
    X_cord_trigu = zeros(num_triangles, 3);
    Y_cord_trigu = zeros(num_triangles, 3);
    X_cord_trigu(1, 1) = initial_Xcoordinate;
    Y_cord_trigu(1, 1) = initial_Ycoordinate;
    X_cord_trigu(1, 2) = initial_X2coordinate;
    Y_cord_trigu(1, 2) = initial_Y2coordinate;

    % Initialize dictionary to store coordinates
    station_coords = containers.Map('KeyType', 'char', 'ValueType', 'any');

    % Store the initial coordinates
    station_coords(triangles{1}{1}) = [initial_Xcoordinate, initial_Ycoordinate];
    station_coords(triangles{1}{2}) = [initial_X2coordinate, initial_Y2coordinate];

    % Populate the x-coordinate matrix for the first triangle
    for i =1
        for j = 3
        X_cord_trigu(1, j) = X_cord_trigu(1, j-1) + Depparture(1, j-1);
        Y_cord_trigu(1, j) = Y_cord_trigu(1, j-1) + Lattitude(1, j-1);
        % Update dictionary
        station_coords(triangles{1}{j}) = [X_cord_trigu(1, j), Y_cord_trigu(1, j)];
        end
    end

    % Populate the x-coordinate matrix for the subsequent triangles
    for i = 2:num_triangles
        for j = 1:3
            current_station = triangles{i}{j};

            if isKey(station_coords, current_station)
                % If the station already exists, use its stored coordinates
                coords = station_coords(current_station);
                X_cord_trigu(i, j) = coords(1);
                Y_cord_trigu(i, j) = coords(2);
            else
                if j == 1
                    % Search previous triangles for the same station
                    found = false;
                    for k = 1:i-1
                        for l = 1:3
                            if strcmp(triangles{k}{l}, current_station)
                                X_cord_trigu(i, j) = X_cord_trigu(k, l);
                                Y_cord_trigu(i, j) = Y_cord_trigu(k, l);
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
                        X_cord_trigu(i, j) = X_cord_trigu(i, 3) + Depparture(i, 3);
                        Y_cord_trigu(i, j) = Y_cord_trigu(i, 3) + Lattitude(i, 3);
                    end

                    % Store new coordinates in the dictionary
                    station_coords(current_station) = [X_cord_trigu(i, j), Y_cord_trigu(i, j)];
                else
                    % Calculate subsequent vertices based on the previous vertex
                    X_cord_trigu(i, j) = X_cord_trigu(i, j-1) + Depparture(i, j-1);
                    Y_cord_trigu(i, j) = Y_cord_trigu(i, j-1) + Lattitude(i, j-1);

                    % Store the calculated coordinates in the dictionary
                    station_coords(current_station) = [X_cord_trigu(i, j), Y_cord_trigu(i, j)];
                end
            end
        end
    end


    % Display the x-coordinates
    disp('X-coordinates of the vertices:');
    disp(X_cord_trigu);
    disp('Y-coordinates of the vertices:');
    disp(Y_cord_trigu);


    %Plot
    figure;
    hold on;
    for i = 1:length(triangles)
        % Get coordinates of the current triangle
        tri_x = X_cord_trigu(i, :);
        tri_y = Y_cord_trigu(i, :);

         % Plot the triangle edges in green
        plot([tri_x, tri_x(1)], [tri_y, tri_y(1)], 'g-', 'LineWidth', 0.8); % 'g-' for green lines

        % Plot the vertices with blue circles (only outline, not filled)
        plot(tri_x, tri_y, 'bo', 'MarkerEdgeColor', 'b', 'MarkerFaceColor', 'none'); % 'bo' for blue outline, no fill

        % Add labels
        for j = 1:3
            text(tri_x(j), tri_y(j), triangles{i}{j}, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 8);
        end
    end
    hold off;

    % Set axis properties
    axis equal;
    xlabel('X Coordinate');
    ylabel('Y Coordinate');
    title('Triangulation Networks');
    grid off;



    function azimusths = calculateAzimuthsForTriangles(initialAzimuth, triangles, internalAngles)
    % initialAzimuth: azimuth of the first line (in degrees)
    % triangles: cell array of triangles defined by their vertices
    % internalAngles: matrix of internal angles of the triangles (in degrees)

    numTriangles = size(triangles, 1);
    azimusths = zeros(numTriangles, 3);
    reverseAzimuths = containers.Map('KeyType', 'char', 'ValueType', 'double');

    % Function to create a key for a station pair
    createKey = @(firstElement, secondElement) sprintf('%s-%s', firstElement, secondElement);

    % Initialize azimuth for the first triangle
    firstTriangle = triangles{1}; % Correct indexing for cell array
    azimusths(1, 1) = initialAzimuth;
    azimusths(1, 2) = mod(azimusths(1, 1) + 180 - internalAngles(1, 2), 360);
    azimusths(1, 3) = mod(azimusths(1, 2) + 180 - internalAngles(1, 3), 360);

    % Store azimuths and reverse azimuths for the first triangle
    storeAzimuths(firstTriangle, azimusths(1, :), reverseAzimuths, createKey);

    % Loop over each subsequent triangle to calculate the azimuths
    for i = 2:numTriangles
        currentTriangle = triangles{i}; % Correct indexing for cell array

        for j = 1:3
            % Access elements correctly
            pair = createKey(currentTriangle{j}, currentTriangle{mod(j, 3) + 1});
            reversePair = createKey(currentTriangle{mod(j, 3) + 1}, currentTriangle{j});

            if isKey(reverseAzimuths, pair)
                azimusths(i, j) = reverseAzimuths(pair);
            elseif isKey(reverseAzimuths, reversePair)
                azimusths(i, j) = reverseAzimuths(reversePair);
            else
                azimusths(i, j) = mod(azimusths(i, mod(j-2,3)+1) + 180 - internalAngles(i, j), 360);
            end
        end

        % Store azimuths and reverse azimuths for the current triangle
        storeAzimuths(currentTriangle, azimusths(i, :), reverseAzimuths, createKey);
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

    % Helper function to create symmetric keys for triangulation
    function key = createKey(station1, station2)
        % Sort stations to ensure consistent key creation
        stations = sort({station1, station2});
        key = sprintf('%s-%s', stations{1}, stations{2});
    end
