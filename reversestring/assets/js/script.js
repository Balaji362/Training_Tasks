function reverseString(){
    var input=document.getElementById("revString").value.trim();
    var errorDiv=document.getElementById("validateError");
    var resultDiv=document.getElementById("passResult");
    
    errorDiv.innerHTML="";
    resultDiv.innerHTML="";

    if(input == ""){
        errorDiv.innerHTML = "Please enter a sentence";
    }else if(/\d/.test(input)){
        errorDiv.innerHTML = "Numbers are not allowed";
    }else if (/[^a-zA-Z\s]/.test(input)) {
        errorDiv.innerHTML = "Special character(s) are not allowed";
    }else if(input.length == 1){
        errorDiv.innerHTML = "Please enter more than one character";
    }else{
        var revString = "";
        for(var i=input.length-1;i>=0;i--){
            revString+=input[i]
        }
        resultDiv.innerHTML= "Reverse string:"+" "+revString;
    }
}