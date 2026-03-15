const token = "donasiapps12345678910";
const xusername = "donasiapps";
const xpassword = "donasiapps12345";
const url = "https://apidonasi.faisalarrp.online/webServices";

class NetworkUrl {
  static String register() {
    return "$url/register.php";
  }

  static String login() {
    return "$url/login.php";
  }

  static String logout() {
    return "$url/logout.php";
  }

  static String verifyOtp() {
    return "$url/verify_email.php";
  }

  static String creatorRequest() {
    return "$url/creator_request.php";
  }

  static String admincreatorList() {
    return "$url/admin_creator_list.php";
  }

  static String admincreatorUpdate() {
    return "$url/admin_creator_update.php";
  }

  static String creatorStatus() {
    return "$url/creator_status.php";
  }

  static String createCampaign() {
    return "$url/create_campaign.php";
  }

  static String myCampaigns() {
    return "$url/my_campaigns.php";
  }

  static String syncCampaign() {
    return "$url/sync_campaign.php";
  }

  static String campaignDelete() {
    return "$url/campaign_delete.php";
  }

  static String campaignUpdate() {
    return "$url/campaign_update.php";
  }

  static String campaignList() {
    return "$url/campaign_list.php";
  }

  static String createDonation() {
    return "$url/create_donation.php";
  }

  static String checkPayment() {
    return "$url/check_payment.php";
  }

  static String syncOnchainReceipts() {
    return "$url/sync_onchain_receipts.php";
  }

  static String claimPepare() {
    return "$url/claim_prepare.php";
  }

  static String myDonations() {
    return "$url/my_donations.php";
  }

  static String mintNft() {
    return "$url/mint_nft.php";
  }

  static String creatorWithdrawRequest() {
    return "$url/creator_withdraw_request.php";
  }

  static String myWithdrawals() {
    return "$url/my_withdrawals.php";
  }

  static String adminWithdrawList() {
    return "$url/admin_withdraw_list.php";
  }

  static String adminWithdrawDecide() {
    return "$url/admin_withdraw_update.php";
  }

  static String withdrawProofUpload() {
    return "$url/withdraw_proof_upload.php";
  }
}
