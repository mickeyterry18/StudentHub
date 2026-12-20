// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
import "./tilt"
window.showItems = function(category){

let display=document.getElementById("items-display");


let items={

books:[
"📖 Mathematics Book",
"📕 Programming Book",
"📗 Notes"
],


electronics:[
"💻 Laptop",
"📱 Phone",
"🎧 Earphones"
],


hostel:[
"🪑 Chair",
"🛏 Mattress",
"🗄 Desk"
]

};



display.innerHTML="";


items[category].forEach((item,index)=>{


let div=document.createElement("div");


div.className="circle-item";


div.style.animationDelay=`${index * .3}s`;


div.innerHTML=item;


display.appendChild(div);


});


}