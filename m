Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929821;
	b=WfN8sbrqGpM2DoHE1otsWU1WKNRi4An8FOk+9BU4GQaZwCmT3PaoNVxIFpVQGP1RmrgW
	 mQEFuGMDelkX+uK/Yrf6X6ux2/kRmZxwLhSk9d5vW4kEsHFtilcdrW4zg4yz/1O1/aI5R
	 aoAiWSu3OnqXo4N4dM5JHMQ5FJFKzd7ggwArs+8K0GoO+9RNStZfl5eB251GQVLfHiHYn
	 k1ywTtaLrIrkw6RdQKBoJsdMAK+BPxh+Zcfgej67D/VCUmrXmJm6S1ZZYZGVtA0ZtctYa
	 JGf6rjt0+eIeQWffXOfhhgNzrk+JmXiZkvqJT3Tm9LftGV6mGlgXVq3BqB3kxEqlekw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929821;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YLJLE3+2kykBEYwuXyvR6jAnGbfPLVnqDxu02W6Igag=;
	b=PwChHzDYIbo2uut4SlpB8/YDy5zos38i3DeTmHNy1VZkLrNuHENMS88aC6DE3vrw2Ail
	 y0oHI2lmDOMjsGp691hgfEhZsPrk9rQG+V20LCOG6xY9FGB59/WXebYQWS3w2HzBfagAO
	 MI3mxYn4xs8O9NOZeqxr9pQG3igNyJIkH5njzYLUNj7JmE2Aw6wvovL3bk7fRgS/XGKWa
	 x5CMq847+h3eyv6QD16CF381clKsi9cE7iKA/gyXLC4D0HuPqWomsPxtt5Mpz768fSykk
	 TjU7IOkA7LeHzEkOym5F+72ZZeX6HA/uiOTCeBdj+kHJsXApq5iNwWpByVEorpF9XGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B089F606A31A
	for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 08:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B089F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-722196b4357so742862eaf.3
        for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 00:57:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929819; x=1798534619;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YLJLE3+2kykBEYwuXyvR6jAnGbfPLVnqDxu02W6Igag=;
        b=C4R1EMfj5/ACyglC+SVNJLdeS6tJWthqKQ9VbhokLEDXmf0fzIHwu1Ckz0vcLOYQO3
         Zj9eAaT3A5YrYn4JM9gfXa8ZUOI8iA1E/9yIe5bV/3zUPi/TrUybS9OKpWSbaCas8z1s
         kih9LGOA7TjUnPfoi69b0YTAA5YRFZRZzJ38o+lBtL1sYx7GrBv8lV+X476hm64qfZoH
         Xw3NvcmpnnXYKmq6OaBz3DH2ALh0/xnFLdc8wBMPjN7Mgx42rUZFGePr4T44lH+8LpgW
         +35K5mqLj8PrM9tPuisvQrUNeXSwpPRxfcpzoKaaJrmPlkEhkNb66vWk/MvW+yr1JyHq
         nozA==
X-Gm-Message-State: AB4q+uE7SOQ6aVQZQLI9QguHiZKTYfjQ2HclluU69gem+BPDtZUcwO2O
	W1ow5ouQEyWFsSEth3icJgi+IoJZ87w8uuCaKNrLuQhMSGZL/mF4rwqf5xPlt+/h+s7oeaf9Rm7
	0/mXL7ukXK9WbYgckleg+pkXe2GG4i4kBfaNQ1Z4r5oJFmShwO6R3hiQsgqA=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:c5d2:20b0:71a:ef28:e45d with SMTP id
 006d021491bc7-73ac68661e5mr710756eaf.59.1797929819744; Tue, 22 Dec 2026
 00:56:59 -0800 (PST)
Date: Tue, 22 Dec 2026 00:56:59 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2a3b5b.730ae3bf.1c51ce.0025.GAE@google.com>
Subject: [moderation/CI] Re: Host support for SMT and Enhanced SMT Protection
From: syzbot ci <syzbot+ci25b9e9143c37cd75@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v7] Host support for SMT and Enhanced SMT Protection
https://lore.kernel.org/all/cover.1797289143.git.prsampat@amd.com
* [Patch v7 1/3] KVM: SVM: Re-queue events that were never injected
* [Patch v7 2/3] KVM: SVM: Add host support for SMT Protection
* [Patch v7 3/3] KVM: SVM: Add host support for Enhanced SMT Protection

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/bb33533f-4ab7-4de7-9372-b3d41a26db5d

***

kernel build error

tree:      kvm-next
URL:       https://kernel.googlesource.com/pub/scm/virt/kvm/kvm/
base:      dac9b004693f68b02a2848ead4a70c190233fdb2
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/a191376e-0a0f-434d-9524-fbe19e9fb23=
2/config

arch/x86/kvm/svm/sev.c:1050:9: error: no member named 'vcpu_id' in 'struct =
sev_es_save_area'
arch/x86/kvm/svm/sev.c:1055:9: error: no member named 'vcpu_sibling_mask' i=
n 'struct sev_es_save_area'

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[ashish.kalra@amd.com bp@alien8.de dave.hansen@linux.intel.com haiyangz@mic=
rosoft.com kim.phillips@amd.com kvm@vger.kernel.org linux-doc@vger.kernel.o=
rg linux-kernel@vger.kernel.org michael.roth@amd.com mingo@redhat.com nikun=
j@amd.com pbonzini@redhat.com prsampat@amd.com seanjc@google.com tglx@kerne=
l.org thomas.lendacky@amd.com wei.liu@kernel.org x86@kernel.org]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

