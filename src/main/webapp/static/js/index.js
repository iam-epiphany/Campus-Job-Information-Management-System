$(function(){
	$('span.input-group-btn>button').click(function(){
		var flag = $('div.choose>ul>li>input:checked').val();
		var keyWord = $('#keyWord').val();
		console.log("flag-==="+flag+" keyword=="+keyWord);
		if(flag == null || typeof (flag) == 'undefined'){
			swal("请选择相应的类型"," ","error");
			return;
		}
		else if(keyWord == null || keyWord == ''){
			swal("请输入相应的关键字"," ","error");
			return;
		}else{
            location.href = "/index1/findBySocialOrSchool?flag="+flag+"&keyWord="+keyWord;
		}
	})

    var index = 0;
    var slides = $(".img-slide");

    // 显示第一张图片
    slides.eq(index).show();

    // 轮播效果
    function changeImg() {
        slides.hide(); // 隐藏所有图片
        slides.eq(index).show(); // 显示当前索引的图片
        index++;
        if (index >= slides.length) {
            index = 0;
        }
    }

    // 设置定时器，每隔两秒切换一张图片
    var interval = setInterval(changeImg, 3000);

    // 点击下一页按钮
    $("#nextBtn").click(function() {
        clearInterval(interval); // 清除定时器
        changeImg(); // 切换到下一张图片
        interval = setInterval(changeImg, 3000); // 重新设置定时器
    });

    // 点击上一页按钮
    $("#prevBtn").click(function() {
        clearInterval(interval); // 清除定时器
        index -= 2; // 回退两张图片
        if (index < 0) {
            index = slides.length - 1; // 如果回退到第一张之前，则回到最后一张
        }
        changeImg(); // 切换到上一张图片
        interval = setInterval(changeImg, 3000); // 重新设置定时器
    });
});