Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026027;
	b=x8wG3GpXnR7KVBToBdFIx+p1RKD/lwgbSOHyacRJx1+dyQOI9/QpuUposCMd3atd73VZ
	 hHlg+dcISCLgyUcOxur2ZCqAxZ2Lz7hVvhFaxnm5A/iHzpsxrQZGNslNSVINCWkL+w04r
	 FuUDHjhcpPm+JVar/vY5YkRt+yhrZPHkPzvAcGn9Z2rs/ClQiAo7rL1kzYNAvFkoBvyU2
	 wTkmeK6m7bqB7gVg3o7Y+etZz+Tjha7T30D0zLMZ/Nv7G4IcJ55sHxegTgacOipyX3e38
	 1m1pgzD2VfrPa2S9MKLQmRtazTykRdNZ2WAH/2onRSWySXlbrVptEl5jTSeIk9AOTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026027;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ryU5iAPQJPrKeo9jR4oybsYKyKT5NRA4+J0rLfQ4E7M=;
	b=EkPWZaOCi2p1NbfiMaXOE9KY6E4ggux2+7/Z809gjyUEAUdrfHvDHG83yHLHdhu+SAkq
	 /obuRfiWBo8G5Sy/zSOaHCGMPese2lbFC0hokBsC+A/rvZLV+6iQ5exIphKFH0X1GCOx+
	 kNNek81U4QQuYJDYTnZaNqTM6OrcPdzaqJ6boEI8c/FWZGLiV/RsdVdDlFCSGFeG8TUPS
	 LlDMB9KnPwLYgXDvrIMf4i+ec1hAzw9SYppl+0DpTzP5Td8uZpgwM5oeplSFe3UhPxcF8
	 M6Eax4l3MGEPQYeJvv1/SDzKRwel+GJ+Ta8lvjEDpEckDDk9SLscHayXjZmeZUWhp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52622606A336
	for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 11:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52622606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c734afb8deso1865355b6e.1
        for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 03:40:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026026; x=1798630826;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ryU5iAPQJPrKeo9jR4oybsYKyKT5NRA4+J0rLfQ4E7M=;
        b=mJCJVZYDU0YITvS3HGb1/00393Oa9EZoOlONDqoiNx6HgR9prEfzHz5qwiSawgUpyG
         9kVDucBCeq3ROzseFPtjuoEjx81qxNWgRLNXOAAqycdr+P1NLQjYy4IVsTUYA/Za42ho
         P49QH1Qzc4NehO1MvvH6K+fZGlnrnFaUemz6PLWJjt1C+mJdbZbXB6JtWugVDD7lJtsb
         rA3wJXTd4lqkiVLczJA70t6yEl7aJLjfgjtds5Sj0wgyxPPXUz5gkSJuVxDj+i/2d/4E
         peTlp0Jk8qpm3n063LpCYFtIgxAnamWDCNRa1tYzjfVCz8Cl4dY8ldl60nssoxdEe3Ia
         1F5w==
X-Gm-Message-State: AB4q+uEI1tEFghz+lrXckyi0HYxnoctoK9uXPzJDowjKN+1yvMb+l4DO
	irhGY9aNHN55gmRYtbzJwfKE4urYqEEnUqPnpOPBJ5wvGA9g4jETdMBfnuVMAtIq+IWVDtIDCYa
	gys/fYi8fKgIjNo0HThXLhSIDaaAU/PV3qPmyASvkLlSuLZgX5hADSiMnBA8=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a0a:b0:4d5:295c:a82f with SMTP id
 5614622812f47-589a3976294mr4961257b6e.60.1798026026403; Wed, 23 Dec 2026
 03:40:26 -0800 (PST)
Date: Wed, 23 Dec 2026 03:40:26 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2bb32a.2b5b5d80.356c7.0a1c.GAE@google.com>
Subject: [moderation/CI] Re: Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY
 for ATS2851
From: syzbot ci <syzbot+ci20107bdd46457af0@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for ATS2851
https://lore.kernel.org/all/20261216031016.26470-1-vincent@vincentlarkin.com
* [PATCH] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for ATS2851

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/23b614c9-a39e-46d3-93b0-a858743c7214

***

kernel build error

tree:      torvalds
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux
base:      d01a7af308a4190533103debd3ac7604c3189018
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/6177019d-4493-42f3-b47c-0907f3c1c314/config

drivers/bluetooth/btusb_main.c:4760:23: error: use of undeclared identifier 'HCI_QUIRK_BROKEN_LL_PRIVACY'

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[dfrancio@gmail.com linux-bluetooth@vger.kernel.org luiz.dentz@gmail.com marcel@holtmann.org stable@vger.kernel.org vincent@vincentlarkin.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

