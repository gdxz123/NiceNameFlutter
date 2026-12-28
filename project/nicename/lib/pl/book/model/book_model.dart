class BookModel {
  String eName;
  String fName;
  String cName;
  String fMean;
  String eMean;
  String cMean;

  BookModel(this.eName,this.cName,this.fName,this.eMean,this.cMean,this.fMean);

  BookModel.fromJson(Map<String, dynamic> item)
      : eName = item['eName'],
        cName  = item['cName'],
        fName  = item['fName'],
        eMean = item['eMean'],
        fMean = item['fMean'],
        cMean = item['cMean'];


  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = Map<String, dynamic>();
    data = toJson();
    return data;
  }
}