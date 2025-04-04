function showDate(event){
    event.preventDefault();
    var year = document.getElementById("year");
    var month = document.getElementById("month");
    var date = document.getElementById("date");
    var hour = document.getElementById("hour");
    var minute = document.getElementById("minute");
    var second = document.getElementById("seconds");
    var millisecond = document.getElementById("millisecond");
    var local = document.getElementById("local");
    var utc= document.getElementById("utc");
    var utcmilliseconds=document.getElementById("utcmilliseconds");

    var x=new Date();
    year.value=x.getFullYear();
    month.value=x.getMonth()+1;
    date.value=x.getDate();
    hour.value=x.getHours();
    minute.value=x.getMinutes();
    second.value=x.getSeconds();
    millisecond.value=x.getMilliseconds();
    var a=x.toUTCString();
    utc.value =a;
    utcmilliseconds.value=x.getTime();
    local.value=x.getDate()+"-"+x.getMonth()+"-"+x.getFullYear()+"  "+x.getHours()+":"+x.getMinutes()+":"+x.getSeconds();
}