<body class="cbp-spmenu-push" onload='generateBarCode();'>
    

      <img id='barcode' 
            src="https://api.qrserver.com/v1/create-qr-code/?data=Mani&amp;size=500x500" 
            alt="" 
            title="HELLO" 
            width="10%" 
            height="24%" />
    

<script type="text/javascript">
            function generateBarCode()
            {
                var nric = $('#text').val();
                var url = 'https://api.qrserver.com/v1/create-qr-code/?data=' + nric + '&amp;size=500x500';
                $('#barcode').attr('src', url);
            }           
</script>