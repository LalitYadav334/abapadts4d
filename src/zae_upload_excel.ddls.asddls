@EndUserText.label: 'Abstract entity to upload excel'
define root abstract entity ZAE_UPLOAD_EXCEL
{   
    @UI.hidden: true
    uploaded : abap_boolean;
    _FileStream : association[1] to ZAE_FILE_STREAM on 1 = 1;
    
}
