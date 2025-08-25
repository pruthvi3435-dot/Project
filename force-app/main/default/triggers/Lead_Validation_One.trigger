trigger Lead_Validation_One on Lead (before insert) {
    List<Lead> leads=Trigger.new;
    for(Lead l:leads){
        if(l.leadSource=='Web' && l.Email==null){
            l.addError('Email cannot be blank');
        }
    }

}