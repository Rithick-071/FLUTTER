<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Bootstrap Quiz App</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body class="bg-light">

<div class="container mt-5">
  <div class="card shadow">
    <div class="card-header bg-success text-white text-center">
      <h4>Online Quiz Application</h4>
    </div>

    <div class="card-body">
      <div id="quiz"></div>

      <div class="d-flex justify-content-between mt-3">
        <button class="btn btn-secondary" onclick="prevQ()">Previous</button>
        <button class="btn btn-primary" onclick="nextQ()">Next</button>
      </div>
    </div>
  </div>
</div>

<script>
const quizData = [
 {q:"HTML stands for?", o:["Hyper Text Markup Language","High Text Machine Language","Hyperlinks","None"], a:0},
 {q:"Which is used for styling web pages?", o:["HTML","CSS","Java","Python"], a:1},
 {q:"JavaScript is a ___ language?", o:["Markup","Programming","Query","Database"], a:1},
 {q:"Which symbol is used for ID selector?", o:[".","#","*","@"], a:1},
 {q:"Bootstrap is mainly used for?", o:["Database","Server","UI Design","Logic"], a:2}
];

let i = 0;
let ans = [];

function loadQ(){
  let q = quizData[i];
  let html = `<h5>${i+1}. ${q.q}</h5>`;
  q.o.forEach((x,n)=>{
    html += `
    <div class="form-check">
      <input class="form-check-input" type="radio" name="opt" value="${n}">
      <label class="form-check-label">${x}</label>
    </div>`;
  });
  document.getElementById("quiz").innerHTML = html;
}

function nextQ(){
  let sel = document.querySelector("input[name='opt']:checked");
  if(!sel) return alert("Please select an answer");
  ans[i] = sel.value;
  i++;
  if(i < quizData.length) loadQ();
  else showResult();
}
function prevQ(){
  if(i > 0){ i--; loadQ(); }
}
function showResult(){
  let score = 0;
  quizData.forEach((q,n)=>{
    if(q.a == ans[n]) score++;
  });
  let res = `
  <h4 class="text-center text-success">Quiz Completed</h4>
  <p class="text-center">Your Score: <b>${score} / ${quizData.length}</b></p>
  <button class="btn btn-info w-100" onclick="showAnswers()">Show Answers</button>`; document.getElementById("quiz").innerHTML = res;
}
function showAnswers(){
  let out = "";
  quizData.forEach((q,n)=>{
    out += `<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Bootstrap Quiz App</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body class="bg-light">

<div class="container mt-5">
  <div class="card shadow">
    <div class="card-header bg-success text-white text-center">
      <h4>Online Quiz Application</h4>
    </div>

    <div class="card-body">
      <div id="quiz"></div>

      <div class="d-flex justify-content-between mt-3">
        <button class="btn btn-secondary" onclick="prevQ()">Previous</button>
        <button class="btn btn-primary" onclick="nextQ()">Next</button>
      </div>
    </div>
  </div>
</div>

<script>
const quizData = [
 {q:"HTML stands for?", o:["Hyper Text Markup Language","High Text Machine Language","Hyperlinks","None"], a:0},
 {q:"Which is used for styling web pages?", o:["HTML","CSS","Java","Python"], a:1},
 {q:"JavaScript is a ___ language?", o:["Markup","Programming","Query","Database"], a:1},
 {q:"Which symbol is used for ID selector?", o:[".","#","*","@"], a:1},
 {q:"Bootstrap is mainly used for?", o:["Database","Server","UI Design","Logic"], a:2}
];

let i = 0;
let ans = [];

function loadQ(){
  let q = quizData[i];
  let html = `<h5>${i+1}. ${q.q}</h5>`;
  q.o.forEach((x,n)=>{
    html += `
    <div class="form-check">
      <input class="form-check-input" type="radio" name="opt" value="${n}">
      <label class="form-check-label">${x}</label>
    </div>`;
  });
  document.getElementById("quiz").innerHTML = html;
}function nextQ(){
  let sel = document.querySelector("input[name='opt']:checked");
  if(!sel) return alert("Please select an answer");
  ans[i] = sel.value;
  i++;
  if(i < quizData.length) loadQ();
  else showResult();
}function prevQ(){
  if(i > 0){ i--; loadQ(); }
}function showResult(){
  let score = 0;
  quizData.forEach((q,n)=>{
    if(q.a == ans[n]) score++;
  });  let res = ‘ ’
  <h4 class="text-center text-success">Quiz Completed</h4>
  <p class="text-center">Your Score: <b>${score} / ${quizData.length}</b></p>
  <button class="btn btn-info w-100" onclick="showAnswers()">Show Answers</button>`;
  document.getElementById("quiz").innerHTML = res;
}

function showAnswers(){
  let out = "";
  quizData.forEach((q,n)=>{
    out += `
    <p>
      <b>Q${n+1}: ${q.q}</b><br>
      Your Answer: ${q.o[ans[n]]}<br>
      Correct Answer: ${q.o[q.a]}
    </p>`;
  });
  document.getElementById("quiz").innerHTML += out;
}loadQ();
</script>

</body>
</html>
