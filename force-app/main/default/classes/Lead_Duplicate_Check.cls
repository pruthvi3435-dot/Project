public class Lead_Duplicate_Check {
    public static void call(List<Lead> leads){
    List<Lead> leaddata=[select id,Email,Phone from Lead];
        for(Lead l: leads){
            for(Lead lorg : leaddata){
                if(l.Email==lorg.Email && l.Email!=null && lorg.Email!=null){
                    l.addError('Email already exists');
                }
                if(l.Phone==lorg.Phone && l.Phone!=null && lorg.Phone!=null){
                    l.addError('Phone Number already exists');
                }
            }
        }
    }
}