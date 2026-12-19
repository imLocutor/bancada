function openNui(data) {
    if (data.drugs) {
      let drugsContainer = "";
  
      data.drugs.forEach((drug, index) => {
        drugsContainer += `
          <div class="item select-button" data-key="${index + 1}">
            <div class="container-img"><img src="${drug.image}"></div>
            <ul class="infos-item">
              <li>Qtd atual: <span class="drugCount">${drug.counnInTable}</span></li>
              <li>Qtd no inv: <span>${drug.invQtd}</span></li>
              <li>boost: <span>Desativado</span></li>
            </ul>
           
          </div>`;
      });
      $(".container-itens").html(drugsContainer);
      assignButtonClickHandlers();
    }
    $("#root").css("display", "block");
    $("#root").animate({
      left: "40px"
    }, 500);
  }
  
  function attCountInTable(data) {
    let element = $(`.item[data-key="${data.drug}"]`)
    element.find(".drugCount").text(data.drugcount)
  }
  
  function assignButtonClickHandlers() {
    $('.select-button').click(function () {
      $('.select-button').removeClass('active');
      $(this).addClass('active');
    });
  }
  
  function closeNUI() {
    $.post(`http://bancada/closeNui`, JSON.stringify({}));
    $("#root").animate({
      left: "-360px"
    }, 500, function () {
      $("#root").css("display", "none");
    });
  }
  
  function startSale() {
    $.post(`http://bancada/startSale`, JSON.stringify({}), function () {
      $("#root").animate({
        left: "-360px"
      }, 500, function () {
        $("#root").css("display", "none");
      });
    });
  }
  
  $(document).ready(function () {
    $('#add').click(function () {
      var activeButton = $('.select-button.active');
      if (activeButton.length > 0) {
        var dataKey = activeButton.data('key');
        $.post(`http://bancada/addDrug`, JSON.stringify({ dataKey }));
      }
    });
  
    $('#remove').click(function () {
      var activeButton = $('.select-button.active');
      if (activeButton.length > 0) {
        var dataKey = activeButton.data('key');
        $.post(`http://bancada/removeDrug`, JSON.stringify({ dataKey }));
      }
    });
  
    $('#startSale').click(function () {
      closeNUI();
      startSale();
    });
  
    window.addEventListener("message", ({ data }) => {
      if (data.action) {
        window[data.action](data);
      }
    });
  
    window.addEventListener("keydown", ({ key }) => {
      if (key === "Escape") {
        closeNUI();
      }
    });
  });
  
  const checkbox = document.getElementById('checkbox');
  
  checkbox.addEventListener('change', function() {
      if (this.checked) {
          document.documentElement.classList.add('light-theme');
      } else {
          document.documentElement.classList.remove('light-theme');
      }
  });