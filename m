Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045428;
	b=NZPxX4mYVj78pIaDmrRRolu0PdVlsRzydqrsBHwoH4kTzNdwe+yYM8CmeGV4AUWTRydS
	 kxLU1JSFn2mS8Kvcf8Go36cPCS8R1uWrwyfhp1+pQUUVQFZMOaWmWtQtWOQ5kk2VsAYuc
	 tNNKY6Cxk91B09BWGh2rml943f9zzn5zaNsN5RF7034sML3F9DXmcyL+/n7jBm9BJcBm4
	 9piHpwqkkyjtjUVaB61UGbTiNcbMHXcpWz8N2/r7/IBfrl7r3DkE0iGaZLLmq5Znj5CD3
	 WP3tqj0VHTzt4gh2G46O5mf1Nnm3P9Ivj+GXt93uy1kmFILcRNo1IGkm5c0+opO7sjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045428;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=F4tMizCUIu1Rws6jKmg+x9P7scHgPWPKrPhrxp4CzVs=;
	b=2CHmvc5Y1D8QrQ3+I9S86dyh1Y2Keq2Z91siacZq1BuE3ooD6bB+XEbwStbwGyieCvJp
	 NOJJjsNaDeIAgh1r7i9OgnRph1RTdKdcY3k+q0DNHKXp16O6BEq0gAucWWrsrT5u3FfOb
	 tIUYCNJ/hsiZ064f0lgUZL6Wg06Xk2t71+YlLubNyoHQ/1mMqcJHN9QrbBfJ933GLe6Qw
	 y1pB8ZkoGwtcQoy/qfjsq48pL6uR2c0RtSeb0llMfEKWLbTotz9E9U+0TRbW0M1wLTUAz
	 t/fCU9miAOnMIJikwXsEeYvqPKgm+Hm5mIeGHvmCzuaJHPIrqzfHXG88emEZgVEiZ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52F6606A336
	for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 17:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C52F6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-46ac13882ccso1463107fac.1
        for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 09:03:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045426; x=1798650226;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F4tMizCUIu1Rws6jKmg+x9P7scHgPWPKrPhrxp4CzVs=;
        b=FIISiW9In37utJEf4M3u2UkP48X+wPPSS0hmQ+fVy4K9YBuT/CMjVIbMTYvinBvq75
         gRl3M1yHPebXYVXuNn03fwMY+pj8qfQSbUGEb1ylRzGKbapSkOtRV4H+OMUUUGDkt63T
         HdSWxPtbYXUz+77QhDlsuQHYyL2t+uGl2orTUJsROHWJotW2pIRaLx7ZvpxjFnZk0MZN
         DFseJdH0THPngrWUCdtBZvIrGtuDw8b7y4xVlWnfRBzzaikC3utVxHhVVu4xssTcWTbR
         4u7eNPwGy0zrPZrximKy/JZSTtCczxMtgYXje1p6V04r4xyWouxwTKnpaOpvECdEngsc
         LbhA==
X-Gm-Message-State: AB4q+uF1c5i9sxYghaQ1AwrwPL8qHa/ctPsOsEROhQ39SKQMQdRq2KRD
	684UKFc7PV9UQ2e+7wV017B2a8YOm8xsyN4FCU6r1vNWqFualQvxNDR+i50W5KmanREiKCTkQPg
	XaQn699GmzUOESoLI23A2lJK8WZRlGZsJSHQ7az7M1EQCoTsfOgezsmrPBe4=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c12d:b0:586:fb8f:aadf with SMTP id
 5614622812f47-5899a4979ddmr4993037b6e.6.1798045426672; Wed, 23 Dec 2026
 09:03:46 -0800 (PST)
Date: Wed, 23 Dec 2026 09:03:46 -0800
In-Reply-To: <20261223150726.2436905-2-krystianmkaniewski@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2bfef2.649a30c8.2d8e6e.04d6.GAE@google.com>
Subject: [syzbot ci] Re: usb: gadget: f_mass_storage: use kern_path() and file_open_root()
From: syzbot ci <syzbot+ci9e55603969eac4f1@syzkaller.appspotmail.com>
To: krystianmkaniewski@gmail.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v3] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
https://lore.kernel.org/all/20261223150726.2436905-2-krystianmkaniewski@gmail.com
* [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and file_open_root()

and found no issues.

Full report is available here:
https://ci.syzbot.org/series/7442b778-9933-4316-9ad4-9099b0e63c53

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
