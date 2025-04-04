function mouseEvents(event){
    var mouseclick = document.getElementById("mouseclick");

    mouseclick.value = "";

    if(event.button == 0){
        mouseclick.value = "Left Button is clicked";
        mouseclick.style.color = "darkblue";
    }else if(event.button == 1){
        mouseclick.value = "Middle button is clicked";
        mouseclick.style.color = "red";
    }else if(event.button == 2){
        mouseclick.value = "Right button is clicked";
        mouseclick.style.color = "green";
    }
}
