windowSize = 5;
dispLevels = 16;

% Δημιούργησε τις τιμές των παραλλάξεων
d = 0:dispLevels-1;

% Διάβασε τις εικόνες και μετέτρεψέ τες σε εικόνες κλίμακας του γκρι
left = rgb2gray(imread('Left.png'));
right = rgb2gray(imread('Right.png'));

% Εφάρμοσε ένα γκαουσιανό φίλτρο στις εικόνες
left = imgaussfilt(left,0.6,'FilterSize',5);
right = imgaussfilt(right,0.6,'FilterSize',5);

% Πάρε τις διαστάσεις των εικόνων
[height,width] = size(left);

% Υπολόγισε το κόστος κάθε παράλλαξης
C0 = zeros(height,width,dispLevels);
for i = 1:dispLevels
	right_d = [zeros(height,d(i)),right(:,1:end-d(i))];
	C0(:,:,i) = abs(double(left)-double(right_d));
end

% Υπολόγισε το συσσωρευτικό κόστος κάθε παράλλαξης
C1 = zeros(height,width,dispLevels);
h = fspecial('average',windowSize);
for i = 1:dispLevels
	C1(:,:,i) = conv2(C0(:,:,i),h,'same');
end

% Δημιούργησε τον χάρτη παραλλάξεων
[Y,I] = min(C1,[],3);
dispMap = d(I);

% Μετέτρεψε τον χάρτη παραλλάξεων σε εικόνα
scaleFactor = 256/dispLevels;
dispImage = uint8(dispMap*scaleFactor);

% Εμφάνισε τον χάρτη παραλλάξεων
figure; imshow(dispImage)

% Αποθήκευσε τον χάρτη παραλλάξεων σε αρχείο
imwrite(dispImage,'Disparity.png')