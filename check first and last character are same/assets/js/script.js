function validateString(){
    var input=document.getElementById("word").value.trim();
    var errorDiv=document.getElementById("validateError");

    errorDiv.innerHTML="";


    if(input == ""){
        errorDiv.innerHTML = "Please enter a sentence";
    }else if(/\d/.test(input)){
        errorDiv.innerHTML = "Numbers are not allowed";
    }else if (/[^a-zA-Z\s]/.test(input)) {
        errorDiv.innerHTML = "Special character(s) are not allowed";
    }else if(input.length == 1){
        errorDiv.innerHTML = "Please enter more than one character";
    }else{
        var first=input.charAt(0).toLowerCase();
        var last=input.charAt(input.length-1).toLowerCase();
        
      if(first == last){
           alert("Both the characters are same")
      }
      else{
            errorDiv.innerHTML = "Both the characters are not same";
       }
    }
}