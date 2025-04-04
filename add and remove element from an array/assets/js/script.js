function arrayManipulation(event){
    event.preventDefault();

    var getInput = document.getElementById("enterElements").value.trim();
    var getPosition = document.getElementById("enterPosition").value.trim();
    var addInput = document.getElementById("addElement").value.trim();
    var errorDiv = document.getElementById("validateError");
    var outputDiv = document.getElementById("result");

    errorDiv.innerHTML="";
    outputDiv.innerHTML="";

  
    getInput = getInput.replace(/[\s,]+/g,",").replace(/^,|,$/g,"");
    elementArray = getInput.split(',');
    r = addInput.split(','); 


    if(getInput == ""){
        errorDiv.innerHTML = "Please enter any elements";
        return;
    }

   if(/\d/.test(getInput)){
        errorDiv.innerHTML = "numbers are not allowed";
        return;
    }
    
    if(/[^a-zA-Z\s,]/.test(getInput)){
        errorDiv.innerHTML = "Special characters are not allowed";
        return;
    }
    
    if(elementArray.length<2){
        errorDiv.innerHTML = "Single character is not allowed";
        return;
    }

    var position=parseInt(getPosition);

    if(position<=0){
        errorDiv.innerHTML = "Please enter a positive number";
        return;
    }

    if(position>elementArray.length){
        errorDiv.innerHTML = "Please enter number between given range";
        return;
    }
    
    if(addInput == ""){
        errorDiv.innerHTML = "Please enter any character to add";
        return;
    }
    
    if(/\d/.test(addInput)){
        errorDiv.innerHTML = "numbers are not allowed to add";
        return;
    }
    
    if(/[^a-zA-Z\s,]/.test(addInput)){
        errorDiv.innerHTML = "Special characters are not allowed to add";
        return;
    }
    if(r.length>1){
        errorDiv.innerHTML = "Multiple characters are not allowed to add";
        return;
    }
    
    elementArray[position-1]=addInput;

    outputDiv.innerHTML = "Updated Array:"+" "+elementArray.join(",");

}