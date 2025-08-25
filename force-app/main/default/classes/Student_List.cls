public class Student_List {
    public Student std {set;get;}
    public Student_List(){
        std= new Student();
        std.lastName='Myla';
        std.firstName='Satish';
        std.city='Hyd';
        std.phone='040-1234';
        std.age=60;
        std.isActive=true;
        std.today= Date.today();
    }
}