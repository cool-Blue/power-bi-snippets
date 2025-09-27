// https://pkware.cachefly.net/webdocs/casestudies/APPNOTE.TXT
(ZIPFile, optional contentExtractor as function ) as table =>
let
    _contentExtractor = 
        if contentExtractor <> null then 

    // ZIPFile = File.Contents ( zipFilePath ),
    /* Local file header:

      local file header signature     4 bytes  (0x04034b50)

      version needed to extract       2 bytes
      general purpose bit flag        2 bytes
      compression method              2 bytes
      last mod file time              2 bytes   (8)

      last mod file date              2 bytes

      crc-32                          4 bytes

      compressed size                 4 bytes
      uncompressed size               4 bytes
      file name length                2 bytes
      extra field length              2 bytes

     Date format
        File modification date	stored in standard MS-DOS format:
        Bits 00-04: day
        Bits 05-08: month
        Bits 09-15: years from 1980
      */
    Header = BinaryFormat.Record([
        // version needed to extract, general purpose bit flag, compression method, last mod file time,
        // last mod file date, crc-32
        MiscHeader = BinaryFormat.Binary(8),

        LastModDate = BinaryFormat.ByteOrder(BinaryFormat.UnsignedInteger16, ByteOrder.LittleEndian),

        MiscHeader2 = BinaryFormat.Binary(4),

        BinarySize = BinaryFormat.ByteOrder(BinaryFormat.UnsignedInteger32, ByteOrder.LittleEndian),
        FileSize   = BinaryFormat.ByteOrder(BinaryFormat.UnsignedInteger32, ByteOrder.LittleEndian),
        FileNameLen= BinaryFormat.ByteOrder(BinaryFormat.UnsignedInteger16, ByteOrder.LittleEndian),
        ExtrasLen  = BinaryFormat.ByteOrder(BinaryFormat.UnsignedInteger16, ByteOrder.LittleEndian)    
    ]),
 
    HeaderChoice = BinaryFormat.Choice(
        // consume the first 4 bytes and pass it to the iterator
        BinaryFormat.ByteOrder(BinaryFormat.UnsignedInteger32, ByteOrder.LittleEndian),
        each
            // If not the local file header signature? then return a dummy formatter
            if _ <> 67324752 then
                // This assumes it's the last record because the bytes are not consumed
                BinaryFormat.Record([IsValid = false, Filename=null, Content=null])
            else 
                BinaryFormat.Choice(
                    BinaryFormat.Binary(26),      // Consume Header payload - 14+4+4+2+2 and pass it to the iterator
                    each let
                        modDateWord = Header(_)[LastModDate],
                        year    = Number.BitwiseShiftRight ( modDateWord, 9 ) + 1980,
                        month   = Number.BitwiseShiftRight ( Number.BitwiseAnd ( modDateWord, 480 ), 5 ),
                        day     = Number.BitwiseAnd ( modDateWord, 31 ),
                        attributes = BinaryFormat.Record (
                            [
                                IsValid       = true,
                                LastModDate   = #date ( year, month, day ),
                                Filename      = BinaryFormat.Text(Header(_)[FileNameLen]),
                                Extras        = BinaryFormat.Text(Header(_)[ExtrasLen]),
                                ContentBytes  = BinaryFormat.Transform(
                                    BinaryFormat.Binary(Header(_)[BinarySize]),
                                    (x) => Header(_)[FileSize]
                                )
                            ]
                        )
                    in
                        attributes,
                    type binary                   // enable streaming
                )
    ),
 
    // read until false, last one is included
    ZipFormat = BinaryFormat.List(HeaderChoice, each _[IsValid] = true),
 
    Entries = List.Transform(
        List.RemoveLastN( ZipFormat( ZIPFile ), 1 ),
        (e) => [FileName = e[Filename], ContentBytes = e[ContentBytes], LastModDate = e[LastModDate] ]
    )
in
    Table.FromRecords(Entries)