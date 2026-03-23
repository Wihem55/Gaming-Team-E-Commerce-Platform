 <?php
 require_once"models/InitDb.class.php";
 ?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
 
  <title>donix - Landing Page</title>
  <?php 
    require "header.php"; 
    require_once "includes/class_autoloader.php";

    // database initialization
    $dbinit = new InitDB();
    $dbinit->initDbExec();
  ?>
</head>
<body>
  <div class="slider" style="width: 60%; margin: auto;">
    <ul class="slides">
      <li>
        <img src="./static/images/h0.jpg"> 
        <div class="caption center-align">
          <h3></h3>
          <h5 class="light grey-text text-lighten-3">Build your dream setup with Us.</h5>
        </div>
      </li>
      <li>
        <img src="./static/images/h2.jpg"> 
        <div class="caption center-align">
          <h5 class="bold page-title">From pc to peripherals, we got u covered.</h5>
        </div>
      </li>
      <li>
        <img src="static/images/Banner-Rebate-1.jfif"> 
      </li>
      <li>
        <img src="./static/images/h3.jpg"> 
        <div class="caption center-align">
          <h3 class="bold green-text page-title">RTX </h3>
        </div>
      </li>
      <li>
        <img src="./static/images/h4.jpg"> 
        <div class="caption center-align">
        </div>
      </li>
    </ul>
  </div>
  
  <div class="container" style="margin-top: 100px">
    <div class="row">
      <div class="row" style="margin-bottom: -20px">
        <h4 class="underline white-text bold center">Categories</h4>
      </div>
     
        <div class="col hoverable">
          <a href="product_catalogue.php?category=0" class="hoverable">
            <div class="selectable-card hoverable" style="width: 300px; margin: 50px;">
                <img class="hoverable" width="500"higth="500" src="static/images/c1.gif"/>
              <h5 class="white-text center bold hoverable">Pc Gaming</h5>
            </div>
          </a>
        </div>

        <div class="col">
          <a href="product_catalogue.php?category=1">
            <div class="selectable-card" style="width: 300px; margin: 50px;">
                <img src="./static/images/h2.jpg"/>
              <h5 class="white-text center bold" style="margin-top : 120px">Gaming & Streaming Gear</h5>
            </div>
          </a>
        </div>

        <div class="col">
          <a href="product_catalogue.php?category=2">
            <div class="selectable-card" style="width: 300px; margin: 50px;">
                <img width="500"higth="500" src="./static/images/c3.gif"/>
              <h5 class="white-text center bold">Hardware</h5>
            </div>
          </a>
        </div>
      </div>
    </div>
  </div>

  

  <?php require "footer.php"; ?>
</body>

<script>
  $(document).ready(function(){
    // carousel autoswipe
    $('.slider').slider({full_width: true});

    // counter
    $('.count').each(function () 
    {
      $(this).prop('Counter',0).animate({
        Counter: $(this).text()
      }, {
        duration: 4000,
        easing: 'swing',
        step: function (now) { $(this).text(Math.ceil(now)); }
      });
    });
  });
</script>
</html>