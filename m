Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713714;
	b=4TiW3EVTfwPP87AaRJpXFHZeCOtAut2i3Yma18ueBgczLcVjOUO1yFip0x6ZhmrDahrJ
	 +/2U/CJjLcFFD9eLrcE+YZn2mHuNDYpG0caSkcimiLOortsiYKqdqPkdSfKrDes2MDi4M
	 yiCwpUioVXfHxz2ABo6UkAJeUGXOSDGyR9E0x3K57TKoEJU4pbc3bLbGaZfXSTuvFu31O
	 euRL9oqwJ3XZK87C8owCJO241DMz1qTfBvNjDsgETaDxZU+cHUaK+hgKRbRKelPTGIz7E
	 tCYuDHWaJVaPNnxt0uElgN7p08spU5Fax6K1j1iVHpeIypBB3cccdkJ1knV3GLCL30A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ILPVy+ps7ohu1Y32w70r+gqBgvmAxSU10KoBXHd+hFg=;
	b=4sh8VHnrvp13158ozKNEy8EPKuWhZ+svnvbIZjae77TXNwheosczkwogTUsquWtfyq+O
	 0CxWl2DLwuFKQXURnMY5Wm0yO0I6KZnOqyFqPQewGORu9+gNpH+MvWc+UGUD5puqwEK8k
	 em876ohlxGoFAm2eHdWqPEDjxBTfAyXzcqN+LTMqTS9F/wTl5IV42B2REvHg5unVwQ6TR
	 0rA0SiKYFof3ym2NlGHZx9Ftt3C6F0DtqCp3vNIKyz7NMAvG9e0iJMD9LVbeAhC4QZUna
	 3k8U8NMNdaWYAiylFsRQJaR8R9unTgAHWefZAGiFLiG+IXT0iQfdbHZ7mqZE39KJnIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIqCpQ3S;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E3E606A684
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 10:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E3E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIqCpQ3S
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso275760666b.3
        for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 02:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713712; x=1799318512; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ILPVy+ps7ohu1Y32w70r+gqBgvmAxSU10KoBXHd+hFg=;
        b=cIqCpQ3SvKNGhXqv/A6AlN7U0ZRSnMtKIMpmU+KHFNfnJLxk9xwCgqvbH29DcjThZt
         tEEgFJlvNtiMQx0zM7A/OvCVtTSnd9rkBiWeOYu3RVrTZGBS8OYbXPx44QG8rs5GW3zY
         8DnYlPsnvBr6nJL8M4P6S3FXSoVFl8JODZO7mOmo+EdpSHIArzEyX6Mu7BEIQvavBrk9
         5ACiPLHwvYnXD2+ySMydH9SKEnU3YPn/sG/IiUqU9yL6P1YlEKd0hDMAuUN99e/0Abr7
         3dUXJm0ibc4vmYkYayNSmBPbqyGYwCWbUnu7lOQ47Aonh+gILM4a4hEFdSrUo+bzBWMe
         XxvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713712; x=1799318512;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILPVy+ps7ohu1Y32w70r+gqBgvmAxSU10KoBXHd+hFg=;
        b=dQrcYBMWVKQjBbxMjtliJz7mGuYgudaUlRODeobqd2ve22YH0OsGHbiCnTwG7rrqIR
         gMDRqUb2pS5SUEaJoWLNRLMReaYPbvEdgXqW4xTdbRi36MZrbekKa6j4H5AIhZFlxq4I
         ENuzeaCwqwMH9SG0L1DfGnpDd/LcNabLIBzNxIgeXBTSLbwu1bYCHhcKRn27niIqfxjI
         zCWqhOqL6cCbTvA9+16/Hp4eflXK/vb1Uvsh+O92SZXbtWkFiPUFq5NEe6RE71fMfY35
         TrpkRAwYNye/jEl273WPpbjvD+xkaR2iBltmXIq4aQTp6QslwABAt7gtIwo2xaoA99Lg
         6+Rw==
X-Forwarded-Encrypted: i=1; AL+hErE5GFRJyAvMnw9BY4sE949U6HTzjgnsO3xAEl3L5OhH2S3ipIEmCZ7mbtdVRuw+CkLJRYlV5ws=@lists.linux.dev
X-Gm-Message-State: AB4q+uGDIgtog8U9wDLpF7JH414inLBRZJ4dgIPdh1dt3wOnmko6i3Ep
	JmbFMjXUKei9GHpsi8tB0wVYgJQRtCOnKAj/7dZdiWKMsO6nbNjU4tPAxSRnzNXbvqE=
X-Gm-Gg: AZFdTZcrTOBwa4vMJXJUHOALdgOORI2fzoVV9sw5Z/7tOOoGil/4l1qb1gDyexGmPiM
	f3MC2hhCumJ93XuIEN59YT+r74w8Uozu6ZetRsiDExu5d63junXTCHM2qIU0RJxJnq8EgdvxIyJ
	4NJTSXn7k4kasdcXRVroJ/JydXLl3VW20ISRmS/8Jo/POdPJ1TCCT2uisfCyDroV3NDUtKH56NN
	PBAUwB/YbZWw2hWcvTAR9SaNxONjvwoReX8Gdv3bKTpqcjtTFe/0GUCFDHLhPfWSy8V4/AAZjKL
	sqNg360KsDdpQnT+7DISMPKYUiYX7GOb22l2rznRsstK5wgl8PbXAcV94NqcO7y/FAx5OHEJ5oa
	g0XIEqPgxcrF+NclXM9BMHfE+9T69pETDzX1BHoGZF65znSzP0ISeRfzWpgoTWZrjP9ON/pNJuY
	8hwnTJYqnlbRXk8zvJQJmg1dy879lhIAXw8IF8qYt3yu4KWBf3OSJ1SHLQCz9HrXVz7Hp1Io4hL
	hlOJnrD8t10eBAgcrnMz0rUIccKFdfqbFKRk/Pt+mbOkkF2BJXSgMQIWw3MFJVp2ZGjOkQ1asKQ
	qOXgdk3EMZKKKIzGEUKiwg0gNr8aRyOFGzbNHMONzJAejN2QxQ/ZbonbtzNEUlOVh0rJQZajqF6
	5VpQvd1/etTJwpKWPtguytjn9wZqZ1/rW25rcfYJ8QDu8P4Lsn+TDi+8akHqUAC8wKRJKSyVTmQ
	SXP1Cm4hrQevQ38YjRxxTN8NHrZp7F8yVtiRbXARZtVTaFLO2a+eQ2TGYP9kO7/g4j5C/6yQMuN
	OpZpyxpE+JK
X-Received: by 2002:a17:907:86a5:b0:c56:c70a:7fcc with SMTP id a640c23a62f3a-c59ea801397mr1694863066b.15.1798713712281;
        Thu, 31 Dec 2026 02:41:52 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f332asm1076637466b.40.2026.12.31.02.41.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:41:52 -0800 (PST)
Message-ID: <39e2f4ad-4a9d-4ef3-8c6d-38eca346c355@gmail.com>
Date: Thu, 31 Dec 2026 11:41:50 +0100
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH RFC v2] f2fs: initialize io_sleep_time in
 get_lock_elapsed_time()
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, nogikh@google.com,
 syzbot@lists.linux.dev
References: <03110963-64b7-4e54-b4ad-bdb9630a9461@mail.kernel.org>
Content-Language: en-US
In-Reply-To: <03110963-64b7-4e54-b4ad-bdb9630a9461@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 14:39:01 +0000, syzbot wrote:
> Initialize ts->io_sleep_time to 0 in get_lock_elapsed_time() when
> current->delays is NULL. Because get_lock_elapsed_time() is the sole writer
> of struct f2fs_time_stat, this covers both samples without changing
> callers, reporting 0 for io_sleep_time and matching kernels without
> CONFIG_TASK_DELAY_ACCT.

Taiqi Ding's equivalent fix has already been applied by Jaegeuk Kim to
the F2FS dev-test branch as commit
1c5418507a7792b76a073ac8e6bc603ab3dd4fea:

https://kernel.googlesource.com/pub/scm/linux/kernel/git/jaegeuk/f2fs/+/1c5418507a7792b76a073ac8e6bc603ab3dd4fea

That commit initializes the same field in get_lock_elapsed_time() when
current->delays is NULL. This v2 is superseded by the applied fix.
No code change or new revision is needed.

#syz reject

Thanks,
Krystian
