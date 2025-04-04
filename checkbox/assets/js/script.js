function checkAll(){

    var checkboxes=document.getElementsByClassName("checkbox");

    for( var checkbox of checkboxes){
        checkbox.checked = true;
    }

}

function uncheckAll(){

    var checkboxes=document.getElementsByClassName("checkbox");

    for( var checkbox of checkboxes){
        checkbox.checked = false;
    }

}

function toggleSelected(){

    var checkboxes=document.getElementsByClassName("checkbox");

    for( var checkbox of checkboxes){
        checkbox.checked =! checkbox.checked;
    }

}