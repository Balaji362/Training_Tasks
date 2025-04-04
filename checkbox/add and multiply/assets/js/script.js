function calculate(operation){
     var inputValue = document.getElementById("inputNumbers").value.trim();
     var errorDiv = document.getElementById("validateError");
     var outputValue = document.getElementById("outputNumbers");

     errorDiv.innerHTML="";
     outputValue.value="";


     if(inputValue == ""){
        errorDiv.innerHTML = "Please enter a numbers";
        return;
     }

     if(/[a-zA-Z]/.test(inputValue)){
        errorDiv.innerHTML = "Letters are not allowed";
        return;
     }

     if(/[^\d,\s]/.test(inputValue)){
        errorDiv.innerHTML = "Special characters are not allowed";
        return;
     }

    var filteredInput = inputValue.replace(/[\s,]+/g,",").replace(/^,|,$/g,"");

    var numberList = filteredInput.split(',').map(Number).filter(n => !isNaN(n));

    if(numberList.length<2){
        errorDiv.innerHTML = "Please enter atleast two characters";
        return;
    }

    var result=operation == "add" ?numberList.reduce((a,b) => a+b,0):numberList.reduce((a,b) => a*b,1);

    outputValue.value = result;

}