
// JavaScript 代码
// 背景图片的切换----------------------------------
// JavaScript 代码
const banner = document.querySelector('.banner');
const images = [
    './images/widget-bannerA.jpg',
    './images/widget-bannerB.jpg',
    './images/widget-bannerC.jpg'
];
let currentIndex = 0;

function changeBackgroundImage() {
    currentIndex = (currentIndex + 1) % images.length;
    banner.style.backgroundImage = `url(${images[currentIndex]})`;
}

// 每5秒更换一次背景图片
setInterval(changeBackgroundImage, 10000);

// 初始化背景图片
changeBackgroundImage();