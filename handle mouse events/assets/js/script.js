document.addEventListener("DOMContentLoaded",function(){

    var contentDiv = document.getElementById("content");
    
    contentDiv.addEventListener("contextmenu",function(event){
    event.preventDefault();

    alert("Mouse right click disabled");
});
});
