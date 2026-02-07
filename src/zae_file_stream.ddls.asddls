@EndUserText.label: 'Abstract entity to upload'
define root abstract entity ZAE_FILE_STREAM
{ 
    @Semantics.largeObject: {
        mimeType: 'MimeType',
        fileName: 'FileName',
        acceptableMimeTypes: [ 'application/msexcel' ],
        contentDispositionPreference: #ATTACHMENT
    }
    @EndUserText.label: 'Select Excel File'
    FileStream : abap.rawstring( 0 );
    @Semantics.mimeType: true
    @UI.hidden: true
    MimeType   : abap.char( 128 );
    @UI.hidden: true
    FileName   : abap.char( 128 );    
}
