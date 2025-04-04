function findVowel(){
    var input=document.getElementById("word").value.trim();
    var errorDiv=document.getElementById("error");
    var resultDiv=document.getElementById("result");

    errorDiv.innerHTML="";
    resultDiv.innerHTML="";

    if(input == ""){
        errorDiv.innerHTML = "Please enter a sentence";
    }else if(/\d/.test(input)){
        errorDiv.innerHTML = "Numbers are not allowed";
    }else if (/[^a-zA-Z\s]/.test(input)) {
        errorDiv.innerHTML = "Special character(s) are not allowed";
    }else if(/\s/.test(input)){
        errorDiv.innerHTML = "Please enter only one word";
    }else{
        var vowels=['a','e','i','o','u'];

        var extractvowels=[...new Set(input.toLowerCase().split("").filter(x=>vowels.includes(x)))];
         
        if(extractvowels.length>0){
            resultDiv.innerHTML = "Vowels"+" "+extractvowels;
        }else{
            resultDiv.innerHTML = "No Vowels find";
        }
    }
}