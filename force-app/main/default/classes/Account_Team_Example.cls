public class Account_Team_Example {
    public static void create(List<Account> accounts){
        List<AccountTeamMember> teams=new List<AccountTeamMember>();
        User u=[select id from User where alias ='wk' ];
        for(Account a:accounts){
           AccountTeamMember atm=new AccountTeamMember();
            atm.AccountId=a.Id;
            atm.UserId=u.Id;
            atm.TeamMemberRole='Account Manager';
            atm.AccountAccessLevel='Read';
            teams.add(atm);
        }
        insert teams;
    }
}