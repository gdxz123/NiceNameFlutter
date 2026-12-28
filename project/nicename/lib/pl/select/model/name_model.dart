class NameModel {
   int id;
   String eName;
   String sourceName;
   String eOrigin;
   String sourceOrigin;
   String eMean;
   String sourceMean;
   String eFamous;
   int _binary = 0;
   List<int> character;

  NameModel(this.id,this.eName,this.sourceName,this.eOrigin,this.sourceOrigin,this.eMean,this.sourceMean,this.eFamous,this.character);

  NameModel.fromJson(Map<String, dynamic> item)
           : id = item.containsKey('id')? item['id'] : 0,
           eName = item.containsKey('en_name')? item['en_name'] : "",
           sourceName  = item.containsKey('source_name')? item['source_name'] : "",
           eOrigin = item.containsKey('en_origin')? item['en_origin'] : "",
           sourceOrigin = item.containsKey('source_origin')? item['source_origin'] : "",
           eMean = item.containsKey('en_mean')? item['en_mean'] : "",
           sourceMean = item.containsKey('source_mean')? item['source_mean'] : "",
           eFamous = item.containsKey('en_famous')? item['en_famous'] : "",
           character = item.containsKey('character')? item['character'].cast<int>() : [];


   Map<String, dynamic> toJson() {
     Map<String, dynamic> data = Map<String, dynamic>();
     data = toJson();
     return data;
   }

   int get binary => _binary;

    set binary(int value) {
      if (_binary != value) {
        _binary = value;
      }
    }
}