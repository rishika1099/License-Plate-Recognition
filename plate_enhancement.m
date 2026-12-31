clc
close all;
clear;
picture=imread("images/plate_input.png");
cc=size(picture,2);
picture=imresize(picture,[300 500]);

if size(picture,3)==3
       picture=rgb2gray(picture);
end

threshold=graythresh(picture);
picture =~im2bw(picture, threshold);
picture = bwareaopen(picture, 30);
imshow(picture)
if cc>2000
       picture1 = bwareaopen(picture, 3500);
else
       picture1 = bwareaopen(picture, 3000);
end

figure,imshow(picture1)
picture2=picture-picture1;
figure,imshow(picture2)
picture2 = bwareaopen(picture2, 200);
figure,imshow(picture2)
