clc
clear all

for p = 1:4
    img = imread(['ATP_OD_W',num2str(p),'.tif']);
    T = ~img(5000:7000,:);
    
    T = imclose(T,ones(10));
    T = BWMker.Mask_Stat(T,0.8);
    img(5000:7000,:)=~T;
    BWMker.Save1Bit_Stat(img,['ATP_OD_W',num2str(p),'_80'],600,600);
end